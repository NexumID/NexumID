.class public final Lcom/djchany/iptv/ui/LiveActivity;
.super Lh/l;
.source "SourceFile"


# static fields
.field public static final synthetic n0:I


# instance fields
.field public E:Landroid/widget/FrameLayout;

.field public F:Landroid/view/View;

.field public G:Landroid/view/View;

.field public H:Landroid/widget/FrameLayout;

.field public I:Landroidx/media3/ui/PlayerView;

.field public J:Landroid/widget/ProgressBar;

.field public K:Landroid/widget/TextView;

.field public L:Landroid/widget/TextView;

.field public M:Landroidx/recyclerview/widget/RecyclerView;

.field public N:Landroidx/recyclerview/widget/RecyclerView;

.field public O:Landroid/widget/LinearLayout;

.field public P:Landroid/view/View;

.field public Q:Landroid/widget/TextView;

.field public R:Landroid/widget/TextView;

.field public S:Ld0/D;

.field public T:LE1/n0;

.field public U:LE1/n0;

.field public V:Ljava/util/List;

.field public W:Ljava/lang/Object;

.field public X:Ljava/lang/String;

.field public Y:Ljava/util/List;

.field public Z:LD1/n;

.field public a0:LD1/n;

.field public b0:Ljava/util/Set;

.field public c0:Z

.field public d0:I

.field public e0:I

.field public final f0:Landroid/os/Handler;

.field public final g0:LM1/h;

.field public final h0:LM1/h;

.field public final i0:LE1/y;

.field public final j0:LE1/y;

.field public k0:Ljava/lang/String;

.field public final l0:LE1/y;

.field public final m0:LE1/F;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Lh/l;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, LN1/r;->g:LN1/r;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->V:Ljava/util/List;

    .line 7
    .line 8
    iput-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->W:Ljava/lang/Object;

    .line 9
    .line 10
    iput-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->Y:Ljava/util/List;

    .line 11
    .line 12
    sget-object v0, LN1/t;->g:LN1/t;

    .line 13
    .line 14
    iput-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->b0:Ljava/util/Set;

    .line 15
    .line 16
    new-instance v0, Landroid/os/Handler;

    .line 17
    .line 18
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 23
    .line 24
    .line 25
    iput-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->f0:Landroid/os/Handler;

    .line 26
    .line 27
    new-instance v0, LE1/u;

    .line 28
    .line 29
    const/4 v1, 0x0

    .line 30
    invoke-direct {v0, p0, v1}, LE1/u;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 31
    .line 32
    .line 33
    new-instance v1, LM1/h;

    .line 34
    .line 35
    invoke-direct {v1, v0}, LM1/h;-><init>(LY1/a;)V

    .line 36
    .line 37
    .line 38
    iput-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->g0:LM1/h;

    .line 39
    .line 40
    new-instance v0, LE1/u;

    .line 41
    .line 42
    const/4 v1, 0x1

    .line 43
    invoke-direct {v0, p0, v1}, LE1/u;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 44
    .line 45
    .line 46
    new-instance v1, LM1/h;

    .line 47
    .line 48
    invoke-direct {v1, v0}, LM1/h;-><init>(LY1/a;)V

    .line 49
    .line 50
    .line 51
    iput-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->h0:LM1/h;

    .line 52
    .line 53
    new-instance v0, LE1/y;

    .line 54
    .line 55
    const/4 v1, 0x1

    .line 56
    invoke-direct {v0, p0, v1}, LE1/y;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 57
    .line 58
    .line 59
    iput-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->i0:LE1/y;

    .line 60
    .line 61
    new-instance v0, LE1/y;

    .line 62
    .line 63
    const/4 v1, 0x2

    .line 64
    invoke-direct {v0, p0, v1}, LE1/y;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 65
    .line 66
    .line 67
    iput-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->j0:LE1/y;

    .line 68
    .line 69
    const-string v0, ""

    .line 70
    .line 71
    iput-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->k0:Ljava/lang/String;

    .line 72
    .line 73
    new-instance v0, LE1/y;

    .line 74
    .line 75
    const/4 v1, 0x3

    .line 76
    invoke-direct {v0, p0, v1}, LE1/y;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 77
    .line 78
    .line 79
    iput-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->l0:LE1/y;

    .line 80
    .line 81
    new-instance v0, LE1/F;

    .line 82
    .line 83
    const/4 v1, 0x0

    .line 84
    invoke-direct {v0, p0, v1}, LE1/F;-><init>(Lh/l;I)V

    .line 85
    .line 86
    .line 87
    iput-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->m0:LE1/F;

    .line 88
    .line 89
    return-void
.end method

.method public static final n(Lcom/djchany/iptv/ui/LiveActivity;LD1/l;LD1/l;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 10

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-string p0, ""

    .line 5
    .line 6
    const-string v0, "  "

    .line 7
    .line 8
    if-eqz p1, :cond_1

    .line 9
    .line 10
    iget-wide v1, p1, LD1/l;->c:J

    .line 11
    .line 12
    invoke-static {v1, v2}, LE1/r0;->a(J)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v3

    .line 16
    iget-wide v4, p1, LD1/l;->d:J

    .line 17
    .line 18
    invoke-static {v4, v5}, LE1/r0;->a(J)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v6

    .line 22
    new-instance v7, Ljava/lang/StringBuilder;

    .line 23
    .line 24
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    const-string v3, " - "

    .line 31
    .line 32
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    iget-object p1, p1, LD1/l;->a:Ljava/lang/String;

    .line 42
    .line 43
    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    .line 52
    .line 53
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 54
    .line 55
    .line 56
    move-result-wide v6

    .line 57
    sub-long/2addr v6, v1

    .line 58
    const/16 p1, 0x3e8

    .line 59
    .line 60
    int-to-long v8, p1

    .line 61
    mul-long v6, v6, v8

    .line 62
    .line 63
    sub-long/2addr v4, v1

    .line 64
    const-wide/16 v1, 0x1

    .line 65
    .line 66
    cmp-long p3, v4, v1

    .line 67
    .line 68
    if-gez p3, :cond_0

    .line 69
    .line 70
    move-wide v4, v1

    .line 71
    :cond_0
    div-long/2addr v6, v4

    .line 72
    long-to-int p3, v6

    .line 73
    const/4 v1, 0x0

    .line 74
    invoke-static {p3, v1, p1}, Ly2/d;->i(III)I

    .line 75
    .line 76
    .line 77
    move-result p1

    .line 78
    invoke-virtual {p4, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p4, v1}, Landroid/view/View;->setVisibility(I)V

    .line 82
    .line 83
    .line 84
    goto :goto_0

    .line 85
    :cond_1
    invoke-virtual {p3, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    .line 87
    .line 88
    :goto_0
    if-eqz p2, :cond_2

    .line 89
    .line 90
    iget-wide p3, p2, LD1/l;->c:J

    .line 91
    .line 92
    invoke-static {p3, p4}, LE1/r0;->a(J)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    new-instance p3, Ljava/lang/StringBuilder;

    .line 97
    .line 98
    const-string p4, "A continuaci\u00f3n: "

    .line 99
    .line 100
    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    .line 105
    .line 106
    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    iget-object p1, p2, LD1/l;->a:Ljava/lang/String;

    .line 110
    .line 111
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    if-eqz p1, :cond_2

    .line 119
    .line 120
    move-object p0, p1

    .line 121
    :cond_2
    invoke-virtual {p5, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    .line 123
    .line 124
    return-void
.end method

.method public static final o(Lcom/djchany/iptv/ui/LiveActivity;)V
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    iget v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->d0:I

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    const/4 v2, 0x0

    .line 10
    const/16 v3, 0x8

    .line 11
    .line 12
    const-string v4, "tvStatus"

    .line 13
    .line 14
    if-lt v0, v3, :cond_4

    .line 15
    .line 16
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->J:Landroid/widget/ProgressBar;

    .line 17
    .line 18
    if-eqz v0, :cond_3

    .line 19
    .line 20
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 21
    .line 22
    .line 23
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->K:Landroid/widget/TextView;

    .line 24
    .line 25
    if-eqz v0, :cond_2

    .line 26
    .line 27
    const-string v3, "Canal no disponible. Prueba otro o cambia el formato en Ajustes"

    .line 28
    .line 29
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 30
    .line 31
    .line 32
    iget-object p0, p0, Lcom/djchany/iptv/ui/LiveActivity;->K:Landroid/widget/TextView;

    .line 33
    .line 34
    if-eqz p0, :cond_1

    .line 35
    .line 36
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    throw v1

    .line 44
    :cond_2
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    throw v1

    .line 48
    :cond_3
    const-string p0, "pbLoading"

    .line 49
    .line 50
    invoke-static {p0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    throw v1

    .line 54
    :cond_4
    add-int/lit8 v0, v0, 0x1

    .line 55
    .line 56
    iput v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->d0:I

    .line 57
    .line 58
    iget-object v3, p0, Lcom/djchany/iptv/ui/LiveActivity;->K:Landroid/widget/TextView;

    .line 59
    .line 60
    if-eqz v3, :cond_7

    .line 61
    .line 62
    new-instance v5, Ljava/lang/StringBuilder;

    .line 63
    .line 64
    const-string v6, "Reconectando\u2026 ("

    .line 65
    .line 66
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    const-string v0, ")"

    .line 73
    .line 74
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    .line 83
    .line 84
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->K:Landroid/widget/TextView;

    .line 85
    .line 86
    if-eqz v0, :cond_6

    .line 87
    .line 88
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 89
    .line 90
    .line 91
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->f0:Landroid/os/Handler;

    .line 92
    .line 93
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->j0:LE1/y;

    .line 94
    .line 95
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 96
    .line 97
    .line 98
    iget p0, p0, Lcom/djchany/iptv/ui/LiveActivity;->d0:I

    .line 99
    .line 100
    int-to-long v2, p0

    .line 101
    const-wide/16 v4, 0x3e8

    .line 102
    .line 103
    mul-long v2, v2, v4

    .line 104
    .line 105
    const-wide/16 v4, 0x1388

    .line 106
    .line 107
    cmp-long p0, v2, v4

    .line 108
    .line 109
    if-lez p0, :cond_5

    .line 110
    .line 111
    move-wide v2, v4

    .line 112
    :cond_5
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 113
    .line 114
    .line 115
    :goto_0
    return-void

    .line 116
    :cond_6
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    throw v1

    .line 120
    :cond_7
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    throw v1
.end method

.method public static final p(Lcom/djchany/iptv/ui/LiveActivity;)V
    .locals 7

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "play_id"

    .line 6
    .line 7
    const/4 v2, -0x1

    .line 8
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    iget-object v3, p0, Lcom/djchany/iptv/ui/LiveActivity;->V:Ljava/util/List;

    .line 13
    .line 14
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v4

    .line 22
    const/4 v5, 0x0

    .line 23
    if-eqz v4, :cond_1

    .line 24
    .line 25
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v4

    .line 29
    move-object v6, v4

    .line 30
    check-cast v6, LD1/n;

    .line 31
    .line 32
    iget v6, v6, LD1/n;->a:I

    .line 33
    .line 34
    if-ne v6, v0, :cond_0

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    move-object v4, v5

    .line 38
    :goto_0
    check-cast v4, LD1/n;

    .line 39
    .line 40
    const-string v0, "__all"

    .line 41
    .line 42
    if-eqz v4, :cond_7

    .line 43
    .line 44
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    invoke-virtual {v2, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    iget-object v1, v4, LD1/n;->e:Ljava/lang/String;

    .line 52
    .line 53
    if-eqz v1, :cond_6

    .line 54
    .line 55
    iget-object v2, p0, Lcom/djchany/iptv/ui/LiveActivity;->W:Ljava/lang/Object;

    .line 56
    .line 57
    instance-of v3, v2, Ljava/util/Collection;

    .line 58
    .line 59
    if-eqz v3, :cond_2

    .line 60
    .line 61
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    .line 62
    .line 63
    .line 64
    move-result v3

    .line 65
    if-eqz v3, :cond_2

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_2
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 69
    .line 70
    .line 71
    move-result-object v2

    .line 72
    :cond_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 73
    .line 74
    .line 75
    move-result v3

    .line 76
    if-eqz v3, :cond_4

    .line 77
    .line 78
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v3

    .line 82
    check-cast v3, LE1/C;

    .line 83
    .line 84
    iget-object v3, v3, LE1/C;->a:Ljava/lang/String;

    .line 85
    .line 86
    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 87
    .line 88
    .line 89
    move-result v3

    .line 90
    if-eqz v3, :cond_3

    .line 91
    .line 92
    move-object v5, v1

    .line 93
    :cond_4
    :goto_1
    if-nez v5, :cond_5

    .line 94
    .line 95
    goto :goto_2

    .line 96
    :cond_5
    move-object v0, v5

    .line 97
    :cond_6
    :goto_2
    invoke-virtual {p0, v0}, Lcom/djchany/iptv/ui/LiveActivity;->z(Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {p0, v4}, Lcom/djchany/iptv/ui/LiveActivity;->w(LD1/n;)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/LiveActivity;->s()V

    .line 104
    .line 105
    .line 106
    goto/16 :goto_9

    .line 107
    .line 108
    :cond_7
    sget-object v1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 109
    .line 110
    if-eqz v1, :cond_14

    .line 111
    .line 112
    invoke-static {}, Ly2/l;->F()Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v3

    .line 116
    const-string v4, "last_cat_"

    .line 117
    .line 118
    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v3

    .line 122
    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    if-eqz v1, :cond_a

    .line 127
    .line 128
    iget-object v3, p0, Lcom/djchany/iptv/ui/LiveActivity;->W:Ljava/lang/Object;

    .line 129
    .line 130
    instance-of v4, v3, Ljava/util/Collection;

    .line 131
    .line 132
    if-eqz v4, :cond_8

    .line 133
    .line 134
    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    .line 135
    .line 136
    .line 137
    move-result v4

    .line 138
    if-eqz v4, :cond_8

    .line 139
    .line 140
    goto :goto_3

    .line 141
    :cond_8
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 142
    .line 143
    .line 144
    move-result-object v3

    .line 145
    :cond_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 146
    .line 147
    .line 148
    move-result v4

    .line 149
    if-eqz v4, :cond_a

    .line 150
    .line 151
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    move-result-object v4

    .line 155
    check-cast v4, LE1/C;

    .line 156
    .line 157
    iget-object v4, v4, LE1/C;->a:Ljava/lang/String;

    .line 158
    .line 159
    invoke-virtual {v4, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 160
    .line 161
    .line 162
    move-result v4

    .line 163
    if-eqz v4, :cond_9

    .line 164
    .line 165
    goto :goto_4

    .line 166
    :cond_a
    :goto_3
    move-object v1, v5

    .line 167
    :goto_4
    if-nez v1, :cond_c

    .line 168
    .line 169
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->b0:Ljava/util/Set;

    .line 170
    .line 171
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    .line 172
    .line 173
    .line 174
    move-result v1

    .line 175
    if-nez v1, :cond_b

    .line 176
    .line 177
    const-string v0, "__fav"

    .line 178
    .line 179
    goto :goto_5

    .line 180
    :cond_b
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->W:Ljava/lang/Object;

    .line 181
    .line 182
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 183
    .line 184
    .line 185
    move-result v1

    .line 186
    const/4 v3, 0x3

    .line 187
    if-le v1, v3, :cond_d

    .line 188
    .line 189
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->W:Ljava/lang/Object;

    .line 190
    .line 191
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    move-result-object v0

    .line 195
    check-cast v0, LE1/C;

    .line 196
    .line 197
    iget-object v0, v0, LE1/C;->a:Ljava/lang/String;

    .line 198
    .line 199
    goto :goto_5

    .line 200
    :cond_c
    move-object v0, v1

    .line 201
    :cond_d
    :goto_5
    invoke-virtual {p0, v0}, Lcom/djchany/iptv/ui/LiveActivity;->z(Ljava/lang/String;)V

    .line 202
    .line 203
    .line 204
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->W:Ljava/lang/Object;

    .line 205
    .line 206
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 207
    .line 208
    .line 209
    move-result-object v1

    .line 210
    const/4 v3, 0x0

    .line 211
    const/4 v4, 0x0

    .line 212
    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 213
    .line 214
    .line 215
    move-result v6

    .line 216
    if-eqz v6, :cond_f

    .line 217
    .line 218
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 219
    .line 220
    .line 221
    move-result-object v6

    .line 222
    check-cast v6, LE1/C;

    .line 223
    .line 224
    iget-object v6, v6, LE1/C;->a:Ljava/lang/String;

    .line 225
    .line 226
    invoke-virtual {v6, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 227
    .line 228
    .line 229
    move-result v6

    .line 230
    if-eqz v6, :cond_e

    .line 231
    .line 232
    move v2, v4

    .line 233
    goto :goto_7

    .line 234
    :cond_e
    add-int/lit8 v4, v4, 0x1

    .line 235
    .line 236
    goto :goto_6

    .line 237
    :cond_f
    :goto_7
    invoke-static {}, Ly2/l;->N()Z

    .line 238
    .line 239
    .line 240
    move-result v0

    .line 241
    if-nez v0, :cond_11

    .line 242
    .line 243
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->N:Landroidx/recyclerview/widget/RecyclerView;

    .line 244
    .line 245
    if-eqz v0, :cond_10

    .line 246
    .line 247
    new-instance v1, LE1/z;

    .line 248
    .line 249
    const/4 v3, 0x0

    .line 250
    invoke-direct {v1, v2, v3, p0}, LE1/z;-><init>(IILjava/lang/Object;)V

    .line 251
    .line 252
    .line 253
    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 254
    .line 255
    .line 256
    goto :goto_9

    .line 257
    :cond_10
    const-string p0, "rvChannels"

    .line 258
    .line 259
    invoke-static {p0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 260
    .line 261
    .line 262
    throw v5

    .line 263
    :cond_11
    iget-object p0, p0, Lcom/djchany/iptv/ui/LiveActivity;->M:Landroidx/recyclerview/widget/RecyclerView;

    .line 264
    .line 265
    if-eqz p0, :cond_13

    .line 266
    .line 267
    if-gez v2, :cond_12

    .line 268
    .line 269
    goto :goto_8

    .line 270
    :cond_12
    move v3, v2

    .line 271
    :goto_8
    invoke-virtual {p0, v3}, Landroidx/recyclerview/widget/RecyclerView;->a0(I)V

    .line 272
    .line 273
    .line 274
    :goto_9
    return-void

    .line 275
    :cond_13
    const-string p0, "rvCats"

    .line 276
    .line 277
    invoke-static {p0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 278
    .line 279
    .line 280
    throw v5

    .line 281
    :cond_14
    const-string p0, "sp"

    .line 282
    .line 283
    invoke-static {p0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 284
    .line 285
    .line 286
    throw v5
.end method


# virtual methods
.method public final A(LD1/n;)V
    .locals 10

    .line 1
    const v0, 0x7f0a013c

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, v0}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Landroid/widget/TextView;

    .line 9
    .line 10
    const v1, 0x7f0a0144

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0, v1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    move-object v5, v1

    .line 18
    check-cast v5, Landroid/widget/TextView;

    .line 19
    .line 20
    const v1, 0x7f0a0143

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0, v1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    move-object v8, v1

    .line 28
    check-cast v8, Landroid/widget/TextView;

    .line 29
    .line 30
    const v1, 0x7f0a0142

    .line 31
    .line 32
    .line 33
    invoke-virtual {p0, v1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    move-object v7, v1

    .line 38
    check-cast v7, Landroid/widget/TextView;

    .line 39
    .line 40
    const v1, 0x7f0a00d3

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0, v1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    move-object v6, v1

    .line 48
    check-cast v6, Landroid/widget/ProgressBar;

    .line 49
    .line 50
    iget v1, p1, LD1/n;->b:I

    .line 51
    .line 52
    iget-object v2, p1, LD1/n;->c:Ljava/lang/String;

    .line 53
    .line 54
    if-lez v1, :cond_0

    .line 55
    .line 56
    new-instance v3, Ljava/lang/StringBuilder;

    .line 57
    .line 58
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    const-string v1, "  "

    .line 65
    .line 66
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v2

    .line 76
    :cond_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    .line 78
    .line 79
    const-string v0, ""

    .line 80
    .line 81
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 88
    .line 89
    .line 90
    const/4 v0, 0x4

    .line 91
    invoke-virtual {v6, v0}, Landroid/view/View;->setVisibility(I)V

    .line 92
    .line 93
    .line 94
    invoke-static {p0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    new-instance v1, LE1/G;

    .line 99
    .line 100
    const/4 v9, 0x0

    .line 101
    move-object v2, v1

    .line 102
    move-object v3, p1

    .line 103
    move-object v4, p0

    .line 104
    invoke-direct/range {v2 .. v9}, LE1/G;-><init>(LD1/n;Lcom/djchany/iptv/ui/LiveActivity;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;Landroid/widget/TextView;LQ1/d;)V

    .line 105
    .line 106
    .line 107
    const/4 p1, 0x3

    .line 108
    const/4 v2, 0x0

    .line 109
    invoke-static {v0, v2, v1, p1}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 110
    .line 111
    .line 112
    return-void
.end method

.method public final B()V
    .locals 6

    .line 1
    iget-boolean v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->c0:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 7
    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lcom/djchany/iptv/ui/LiveActivity;->q(LD1/n;)V

    .line 11
    .line 12
    .line 13
    :cond_1
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->O:Landroid/widget/LinearLayout;

    .line 14
    .line 15
    const/4 v1, 0x0

    .line 16
    if-eqz v0, :cond_7

    .line 17
    .line 18
    const/4 v2, 0x0

    .line 19
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 20
    .line 21
    .line 22
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 23
    .line 24
    const-string v3, "sp"

    .line 25
    .line 26
    if-eqz v0, :cond_6

    .line 27
    .line 28
    const-string v4, "device_mode"

    .line 29
    .line 30
    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    const-string v5, "mobile"

    .line 35
    .line 36
    invoke-static {v0, v5}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    if-nez v0, :cond_3

    .line 41
    .line 42
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 43
    .line 44
    if-eqz v0, :cond_2

    .line 45
    .line 46
    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    const-string v3, "tablet"

    .line 51
    .line 52
    invoke-static {v0, v3}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    if-eqz v0, :cond_4

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_2
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    throw v1

    .line 63
    :cond_3
    :goto_0
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->P:Landroid/view/View;

    .line 64
    .line 65
    if-eqz v0, :cond_5

    .line 66
    .line 67
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 68
    .line 69
    .line 70
    :cond_4
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->f0:Landroid/os/Handler;

    .line 71
    .line 72
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->i0:LE1/y;

    .line 73
    .line 74
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 75
    .line 76
    .line 77
    const-wide/16 v2, 0x1388

    .line 78
    .line 79
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 80
    .line 81
    .line 82
    return-void

    .line 83
    :cond_5
    const-string v0, "touchBar"

    .line 84
    .line 85
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    throw v1

    .line 89
    :cond_6
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    throw v1

    .line 93
    :cond_7
    const-string v0, "overlay"

    .line 94
    .line 95
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    throw v1
.end method

.method public final C()V
    .locals 8

    .line 1
    iget-boolean v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->c0:Z

    .line 2
    .line 3
    if-nez v0, :cond_8

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 v0, 0x2

    .line 13
    new-array v1, v0, [I

    .line 14
    .line 15
    new-array v0, v0, [I

    .line 16
    .line 17
    iget-object v2, p0, Lcom/djchany/iptv/ui/LiveActivity;->E:Landroid/widget/FrameLayout;

    .line 18
    .line 19
    const/4 v3, 0x0

    .line 20
    if-eqz v2, :cond_7

    .line 21
    .line 22
    invoke-virtual {v2, v1}, Landroid/view/View;->getLocationInWindow([I)V

    .line 23
    .line 24
    .line 25
    iget-object v2, p0, Lcom/djchany/iptv/ui/LiveActivity;->G:Landroid/view/View;

    .line 26
    .line 27
    const-string v4, "previewSlot"

    .line 28
    .line 29
    if-eqz v2, :cond_6

    .line 30
    .line 31
    invoke-virtual {v2, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 32
    .line 33
    .line 34
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 35
    .line 36
    iget-object v5, p0, Lcom/djchany/iptv/ui/LiveActivity;->G:Landroid/view/View;

    .line 37
    .line 38
    if-eqz v5, :cond_5

    .line 39
    .line 40
    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    .line 41
    .line 42
    .line 43
    move-result v5

    .line 44
    const/4 v6, 0x1

    .line 45
    if-ge v5, v6, :cond_1

    .line 46
    .line 47
    const/4 v5, 0x1

    .line 48
    :cond_1
    iget-object v7, p0, Lcom/djchany/iptv/ui/LiveActivity;->G:Landroid/view/View;

    .line 49
    .line 50
    if-eqz v7, :cond_4

    .line 51
    .line 52
    invoke-virtual {v7}, Landroid/view/View;->getHeight()I

    .line 53
    .line 54
    .line 55
    move-result v4

    .line 56
    if-ge v4, v6, :cond_2

    .line 57
    .line 58
    const/4 v4, 0x1

    .line 59
    :cond_2
    invoke-direct {v2, v5, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 60
    .line 61
    .line 62
    const v4, 0x800033

    .line 63
    .line 64
    .line 65
    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 66
    .line 67
    const/4 v4, 0x0

    .line 68
    aget v5, v0, v4

    .line 69
    .line 70
    aget v4, v1, v4

    .line 71
    .line 72
    sub-int/2addr v5, v4

    .line 73
    iput v5, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 74
    .line 75
    aget v0, v0, v6

    .line 76
    .line 77
    aget v1, v1, v6

    .line 78
    .line 79
    sub-int/2addr v0, v1

    .line 80
    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 81
    .line 82
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->H:Landroid/widget/FrameLayout;

    .line 83
    .line 84
    if-eqz v0, :cond_3

    .line 85
    .line 86
    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 87
    .line 88
    .line 89
    return-void

    .line 90
    :cond_3
    const-string v0, "playerFrame"

    .line 91
    .line 92
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    throw v3

    .line 96
    :cond_4
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    throw v3

    .line 100
    :cond_5
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    throw v3

    .line 104
    :cond_6
    invoke-static {v4}, LZ1/g;->h(Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    throw v3

    .line 108
    :cond_7
    const-string v0, "root"

    .line 109
    .line 110
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    throw v3

    .line 114
    :cond_8
    :goto_0
    return-void
.end method

.method public final D(LD1/n;)V
    .locals 5

    .line 1
    iget v0, p1, LD1/n;->a:I

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "live"

    .line 8
    .line 9
    invoke-static {v1, v0}, Ly2/l;->o0(Ljava/lang/String;Ljava/lang/Integer;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    invoke-static {v1}, Ly2/l;->z(Ljava/lang/String;)Ljava/util/Set;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    iput-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->b0:Ljava/util/Set;

    .line 18
    .line 19
    iget-object v1, p1, LD1/n;->c:Ljava/lang/String;

    .line 20
    .line 21
    if-eqz v0, :cond_0

    .line 22
    .line 23
    const-string v0, "\u2605 "

    .line 24
    .line 25
    const-string v2, " agregado a favoritos"

    .line 26
    .line 27
    invoke-static {v0, v1, v2}, LE/h;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    goto :goto_0

    .line 32
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    const-string v1, " quitado de favoritos"

    .line 41
    .line 42
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    :goto_0
    invoke-static {p0, v0}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    iget p1, p1, LD1/n;->a:I

    .line 53
    .line 54
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    invoke-virtual {p0, p1}, Lcom/djchany/iptv/ui/LiveActivity;->y(Ljava/lang/Integer;)V

    .line 59
    .line 60
    .line 61
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->W:Ljava/lang/Object;

    .line 62
    .line 63
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    const/4 v0, 0x0

    .line 68
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    if-eqz v1, :cond_2

    .line 73
    .line 74
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v1

    .line 78
    check-cast v1, LE1/C;

    .line 79
    .line 80
    iget-object v1, v1, LE1/C;->a:Ljava/lang/String;

    .line 81
    .line 82
    const-string v2, "__fav"

    .line 83
    .line 84
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    move-result v1

    .line 88
    if-eqz v1, :cond_1

    .line 89
    .line 90
    goto :goto_2

    .line 91
    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_2
    const/4 v0, -0x1

    .line 95
    :goto_2
    if-ltz v0, :cond_4

    .line 96
    .line 97
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->W:Ljava/lang/Object;

    .line 98
    .line 99
    invoke-static {p1}, LN1/i;->L0(Ljava/util/Collection;)Ljava/util/ArrayList;

    .line 100
    .line 101
    .line 102
    move-result-object p1

    .line 103
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v1

    .line 107
    check-cast v1, LE1/C;

    .line 108
    .line 109
    iget-object v2, p0, Lcom/djchany/iptv/ui/LiveActivity;->b0:Ljava/util/Set;

    .line 110
    .line 111
    invoke-interface {v2}, Ljava/util/Set;->size()I

    .line 112
    .line 113
    .line 114
    move-result v2

    .line 115
    iget-object v3, v1, LE1/C;->a:Ljava/lang/String;

    .line 116
    .line 117
    iget-object v1, v1, LE1/C;->b:Ljava/lang/String;

    .line 118
    .line 119
    new-instance v4, LE1/C;

    .line 120
    .line 121
    invoke-direct {v4, v2, v3, v1}, LE1/C;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    invoke-virtual {p1, v0, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->W:Ljava/lang/Object;

    .line 128
    .line 129
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->T:LE1/n0;

    .line 130
    .line 131
    if-eqz v0, :cond_3

    .line 132
    .line 133
    invoke-virtual {v0, p1}, LE1/n0;->f(Ljava/util/List;)V

    .line 134
    .line 135
    .line 136
    goto :goto_3

    .line 137
    :cond_3
    const-string p1, "catAdapter"

    .line 138
    .line 139
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    const/4 p1, 0x0

    .line 143
    throw p1

    .line 144
    :cond_4
    :goto_3
    return-void
.end method

.method public final E(I)V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->Y:Ljava/util/List;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->V:Ljava/util/List;

    .line 10
    .line 11
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-eqz v1, :cond_1

    .line 16
    .line 17
    return-void

    .line 18
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    const/4 v2, 0x0

    .line 23
    const/4 v3, 0x0

    .line 24
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    if-eqz v4, :cond_3

    .line 29
    .line 30
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v4

    .line 34
    check-cast v4, LD1/n;

    .line 35
    .line 36
    iget-object v5, p0, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 37
    .line 38
    if-eqz v5, :cond_2

    .line 39
    .line 40
    iget v4, v4, LD1/n;->a:I

    .line 41
    .line 42
    iget v5, v5, LD1/n;->a:I

    .line 43
    .line 44
    if-ne v4, v5, :cond_2

    .line 45
    .line 46
    goto :goto_1

    .line 47
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_3
    const/4 v3, -0x1

    .line 51
    :goto_1
    if-gez v3, :cond_4

    .line 52
    .line 53
    :goto_2
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    check-cast p1, LD1/n;

    .line 58
    .line 59
    goto :goto_4

    .line 60
    :cond_4
    add-int/2addr v3, p1

    .line 61
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 62
    .line 63
    .line 64
    move-result p1

    .line 65
    rem-int v1, v3, p1

    .line 66
    .line 67
    if-nez v1, :cond_5

    .line 68
    .line 69
    goto :goto_2

    .line 70
    :cond_5
    xor-int v2, v3, p1

    .line 71
    .line 72
    shr-int/lit8 v2, v2, 0x1f

    .line 73
    .line 74
    or-int/lit8 v2, v2, 0x1

    .line 75
    .line 76
    if-lez v2, :cond_6

    .line 77
    .line 78
    :goto_3
    move v2, v1

    .line 79
    goto :goto_2

    .line 80
    :cond_6
    add-int/2addr v1, p1

    .line 81
    goto :goto_3

    .line 82
    :goto_4
    invoke-virtual {p0, p1}, Lcom/djchany/iptv/ui/LiveActivity;->w(LD1/n;)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/LiveActivity;->B()V

    .line 86
    .line 87
    .line 88
    return-void
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 7

    .line 1
    const-string v0, "event"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    const/16 v1, 0x42

    .line 11
    .line 12
    const/4 v2, 0x1

    .line 13
    if-nez v0, :cond_f

    .line 14
    .line 15
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->R:Landroid/widget/TextView;

    .line 16
    .line 17
    const/4 v3, 0x0

    .line 18
    if-eqz v0, :cond_e

    .line 19
    .line 20
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_f

    .line 25
    .line 26
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    const/4 v4, 0x7

    .line 31
    if-gt v4, v0, :cond_0

    .line 32
    .line 33
    const/16 v5, 0x11

    .line 34
    .line 35
    if-ge v0, v5, :cond_0

    .line 36
    .line 37
    sub-int/2addr v0, v4

    .line 38
    invoke-virtual {p0, v0}, Lcom/djchany/iptv/ui/LiveActivity;->v(I)V

    .line 39
    .line 40
    .line 41
    return v2

    .line 42
    :cond_0
    const/16 v4, 0x90

    .line 43
    .line 44
    if-gt v4, v0, :cond_1

    .line 45
    .line 46
    const/16 v5, 0x9a

    .line 47
    .line 48
    if-ge v0, v5, :cond_1

    .line 49
    .line 50
    sub-int/2addr v0, v4

    .line 51
    invoke-virtual {p0, v0}, Lcom/djchany/iptv/ui/LiveActivity;->v(I)V

    .line 52
    .line 53
    .line 54
    return v2

    .line 55
    :cond_1
    const/16 v4, 0x5c

    .line 56
    .line 57
    if-eq v0, v4, :cond_c

    .line 58
    .line 59
    const/16 v4, 0x5d

    .line 60
    .line 61
    const/4 v5, -0x1

    .line 62
    if-eq v0, v4, :cond_a

    .line 63
    .line 64
    const/16 v4, 0xa6

    .line 65
    .line 66
    if-eq v0, v4, :cond_c

    .line 67
    .line 68
    const/16 v4, 0xa7

    .line 69
    .line 70
    if-eq v0, v4, :cond_a

    .line 71
    .line 72
    iget-boolean v4, p0, Lcom/djchany/iptv/ui/LiveActivity;->c0:Z

    .line 73
    .line 74
    const/16 v6, 0x52

    .line 75
    .line 76
    if-eqz v4, :cond_8

    .line 77
    .line 78
    if-eq v0, v1, :cond_4

    .line 79
    .line 80
    if-eq v0, v6, :cond_3

    .line 81
    .line 82
    const/16 v4, 0xa0

    .line 83
    .line 84
    if-eq v0, v4, :cond_4

    .line 85
    .line 86
    const/16 v4, 0xa5

    .line 87
    .line 88
    if-eq v0, v4, :cond_2

    .line 89
    .line 90
    const/16 v4, 0xac

    .line 91
    .line 92
    if-eq v0, v4, :cond_2

    .line 93
    .line 94
    packed-switch v0, :pswitch_data_0

    .line 95
    .line 96
    .line 97
    goto :goto_1

    .line 98
    :pswitch_0
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/LiveActivity;->t()V

    .line 99
    .line 100
    .line 101
    return v2

    .line 102
    :pswitch_1
    invoke-virtual {p0, v5}, Lcom/djchany/iptv/ui/LiveActivity;->E(I)V

    .line 103
    .line 104
    .line 105
    return v2

    .line 106
    :pswitch_2
    invoke-virtual {p0, v2}, Lcom/djchany/iptv/ui/LiveActivity;->E(I)V

    .line 107
    .line 108
    .line 109
    return v2

    .line 110
    :cond_2
    :pswitch_3
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/LiveActivity;->B()V

    .line 111
    .line 112
    .line 113
    return v2

    .line 114
    :cond_3
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/LiveActivity;->r()V

    .line 115
    .line 116
    .line 117
    return v2

    .line 118
    :cond_4
    :pswitch_4
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->O:Landroid/widget/LinearLayout;

    .line 119
    .line 120
    const-string v0, "overlay"

    .line 121
    .line 122
    if-eqz p1, :cond_7

    .line 123
    .line 124
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    .line 125
    .line 126
    .line 127
    move-result p1

    .line 128
    if-nez p1, :cond_6

    .line 129
    .line 130
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->O:Landroid/widget/LinearLayout;

    .line 131
    .line 132
    if-eqz p1, :cond_5

    .line 133
    .line 134
    const/16 v0, 0x8

    .line 135
    .line 136
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 137
    .line 138
    .line 139
    goto :goto_0

    .line 140
    :cond_5
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    throw v3

    .line 144
    :cond_6
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/LiveActivity;->B()V

    .line 145
    .line 146
    .line 147
    :goto_0
    return v2

    .line 148
    :cond_7
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 149
    .line 150
    .line 151
    throw v3

    .line 152
    :cond_8
    if-ne v0, v6, :cond_f

    .line 153
    .line 154
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->a0:LD1/n;

    .line 155
    .line 156
    if-eqz p1, :cond_9

    .line 157
    .line 158
    invoke-virtual {p0, p1}, Lcom/djchany/iptv/ui/LiveActivity;->D(LD1/n;)V

    .line 159
    .line 160
    .line 161
    :cond_9
    return v2

    .line 162
    :cond_a
    invoke-virtual {p0, v5}, Lcom/djchany/iptv/ui/LiveActivity;->E(I)V

    .line 163
    .line 164
    .line 165
    iget-boolean p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->c0:Z

    .line 166
    .line 167
    if-nez p1, :cond_b

    .line 168
    .line 169
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/LiveActivity;->x()V

    .line 170
    .line 171
    .line 172
    :cond_b
    return v2

    .line 173
    :cond_c
    invoke-virtual {p0, v2}, Lcom/djchany/iptv/ui/LiveActivity;->E(I)V

    .line 174
    .line 175
    .line 176
    iget-boolean p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->c0:Z

    .line 177
    .line 178
    if-nez p1, :cond_d

    .line 179
    .line 180
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/LiveActivity;->x()V

    .line 181
    .line 182
    .line 183
    :cond_d
    return v2

    .line 184
    :cond_e
    const-string p1, "tvMsg"

    .line 185
    .line 186
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 187
    .line 188
    .line 189
    throw v3

    .line 190
    :cond_f
    :goto_1
    iget-boolean v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->c0:Z

    .line 191
    .line 192
    if-eqz v0, :cond_10

    .line 193
    .line 194
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 195
    .line 196
    .line 197
    move-result v0

    .line 198
    if-ne v0, v2, :cond_10

    .line 199
    .line 200
    const/16 v0, 0x17

    .line 201
    .line 202
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 203
    .line 204
    .line 205
    move-result-object v0

    .line 206
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 207
    .line 208
    .line 209
    move-result-object v1

    .line 210
    const/16 v3, 0x13

    .line 211
    .line 212
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 213
    .line 214
    .line 215
    move-result-object v3

    .line 216
    const/16 v4, 0x14

    .line 217
    .line 218
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 219
    .line 220
    .line 221
    move-result-object v4

    .line 222
    const/4 v5, 0x4

    .line 223
    new-array v5, v5, [Ljava/lang/Integer;

    .line 224
    .line 225
    const/4 v6, 0x0

    .line 226
    aput-object v0, v5, v6

    .line 227
    .line 228
    aput-object v1, v5, v2

    .line 229
    .line 230
    const/4 v0, 0x2

    .line 231
    aput-object v3, v5, v0

    .line 232
    .line 233
    const/4 v0, 0x3

    .line 234
    aput-object v4, v5, v0

    .line 235
    .line 236
    invoke-static {v5}, Ly2/l;->e0([Ljava/lang/Object;)Ljava/util/Set;

    .line 237
    .line 238
    .line 239
    move-result-object v0

    .line 240
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 241
    .line 242
    .line 243
    move-result v1

    .line 244
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 245
    .line 246
    .line 247
    move-result-object v1

    .line 248
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 249
    .line 250
    .line 251
    move-result v0

    .line 252
    if-eqz v0, :cond_10

    .line 253
    .line 254
    return v2

    .line 255
    :cond_10
    invoke-super {p0, p1}, Lh/l;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 256
    .line 257
    .line 258
    move-result p1

    .line 259
    return p1

    .line 260
    nop

    .line 261
    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 10

    .line 1
    const/4 v0, 0x4

    .line 2
    const/4 v1, 0x3

    .line 3
    const/4 v2, 0x2

    .line 4
    const/4 v3, 0x1

    .line 5
    const/4 v4, 0x0

    .line 6
    invoke-super {p0, p1}, Lh/l;->onCreate(Landroid/os/Bundle;)V

    .line 7
    .line 8
    .line 9
    sget-object p1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 10
    .line 11
    const/4 v5, 0x0

    .line 12
    const-string v6, "sp"

    .line 13
    .line 14
    if-eqz p1, :cond_16

    .line 15
    .line 16
    const-string v7, "device_mode"

    .line 17
    .line 18
    invoke-interface {p1, v7, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    const-string v8, "mobile"

    .line 23
    .line 24
    invoke-static {p1, v8}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result p1

    .line 28
    if-eqz p1, :cond_0

    .line 29
    .line 30
    const/4 p1, 0x7

    .line 31
    goto :goto_0

    .line 32
    :cond_0
    const/4 p1, 0x6

    .line 33
    :goto_0
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 34
    .line 35
    .line 36
    sget-object p1, LD1/F;->a:LD1/F;

    .line 37
    .line 38
    sget-object p1, LD1/F;->b:LB/g;

    .line 39
    .line 40
    if-nez p1, :cond_1

    .line 41
    .line 42
    new-instance p1, Landroid/content/Intent;

    .line 43
    .line 44
    const-class v0, Lcom/djchany/iptv/ui/LoginActivity;

    .line 45
    .line 46
    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :cond_1
    const p1, 0x7f0d001f

    .line 57
    .line 58
    .line 59
    invoke-virtual {p0, p1}, Lh/l;->setContentView(I)V

    .line 60
    .line 61
    .line 62
    sget-object p1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 63
    .line 64
    if-eqz p1, :cond_15

    .line 65
    .line 66
    invoke-interface {p1, v7, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    const-string v6, "tablet"

    .line 71
    .line 72
    invoke-static {p1, v6}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    move-result p1

    .line 76
    if-eqz p1, :cond_2

    .line 77
    .line 78
    const p1, 0x7f0a014a

    .line 79
    .line 80
    .line 81
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    check-cast p1, Landroid/widget/TextView;

    .line 86
    .line 87
    const v6, 0x7f110058

    .line 88
    .line 89
    .line 90
    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setText(I)V

    .line 91
    .line 92
    .line 93
    const p1, 0x7f0a013d

    .line 94
    .line 95
    .line 96
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    check-cast p1, Landroid/widget/TextView;

    .line 101
    .line 102
    if-eqz p1, :cond_2

    .line 103
    .line 104
    const v6, 0x7f110059

    .line 105
    .line 106
    .line 107
    invoke-virtual {p1, v6}, Landroid/widget/TextView;->setText(I)V

    .line 108
    .line 109
    .line 110
    :cond_2
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    const/16 v6, 0x80

    .line 115
    .line 116
    invoke-virtual {p1, v6}, Landroid/view/Window;->addFlags(I)V

    .line 117
    .line 118
    .line 119
    const p1, 0x7f0a00e3

    .line 120
    .line 121
    .line 122
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 123
    .line 124
    .line 125
    move-result-object p1

    .line 126
    check-cast p1, Landroid/widget/FrameLayout;

    .line 127
    .line 128
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->E:Landroid/widget/FrameLayout;

    .line 129
    .line 130
    const p1, 0x7f0a00d0

    .line 131
    .line 132
    .line 133
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 134
    .line 135
    .line 136
    move-result-object p1

    .line 137
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->F:Landroid/view/View;

    .line 138
    .line 139
    const p1, 0x7f0a00db

    .line 140
    .line 141
    .line 142
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 143
    .line 144
    .line 145
    move-result-object p1

    .line 146
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->G:Landroid/view/View;

    .line 147
    .line 148
    const p1, 0x7f0a00d7

    .line 149
    .line 150
    .line 151
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    check-cast p1, Landroid/widget/FrameLayout;

    .line 156
    .line 157
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->H:Landroid/widget/FrameLayout;

    .line 158
    .line 159
    const p1, 0x7f0a00d8

    .line 160
    .line 161
    .line 162
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 163
    .line 164
    .line 165
    move-result-object p1

    .line 166
    check-cast p1, Landroidx/media3/ui/PlayerView;

    .line 167
    .line 168
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->I:Landroidx/media3/ui/PlayerView;

    .line 169
    .line 170
    const p1, 0x7f0a00d2

    .line 171
    .line 172
    .line 173
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 174
    .line 175
    .line 176
    move-result-object p1

    .line 177
    check-cast p1, Landroid/widget/ProgressBar;

    .line 178
    .line 179
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->J:Landroid/widget/ProgressBar;

    .line 180
    .line 181
    const p1, 0x7f0a0155

    .line 182
    .line 183
    .line 184
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 185
    .line 186
    .line 187
    move-result-object p1

    .line 188
    check-cast p1, Landroid/widget/TextView;

    .line 189
    .line 190
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->K:Landroid/widget/TextView;

    .line 191
    .line 192
    const p1, 0x7f0a0135

    .line 193
    .line 194
    .line 195
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 196
    .line 197
    .line 198
    move-result-object p1

    .line 199
    check-cast p1, Landroid/widget/TextView;

    .line 200
    .line 201
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->L:Landroid/widget/TextView;

    .line 202
    .line 203
    const p1, 0x7f0a00e4

    .line 204
    .line 205
    .line 206
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 207
    .line 208
    .line 209
    move-result-object p1

    .line 210
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 211
    .line 212
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->M:Landroidx/recyclerview/widget/RecyclerView;

    .line 213
    .line 214
    const p1, 0x7f0a00e5

    .line 215
    .line 216
    .line 217
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 218
    .line 219
    .line 220
    move-result-object p1

    .line 221
    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 222
    .line 223
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->N:Landroidx/recyclerview/widget/RecyclerView;

    .line 224
    .line 225
    const p1, 0x7f0a00cf

    .line 226
    .line 227
    .line 228
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 229
    .line 230
    .line 231
    move-result-object p1

    .line 232
    check-cast p1, Landroid/widget/LinearLayout;

    .line 233
    .line 234
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->O:Landroid/widget/LinearLayout;

    .line 235
    .line 236
    const p1, 0x7f0a0132

    .line 237
    .line 238
    .line 239
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 240
    .line 241
    .line 242
    move-result-object p1

    .line 243
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->P:Landroid/view/View;

    .line 244
    .line 245
    const p1, 0x7f0a015c

    .line 246
    .line 247
    .line 248
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 249
    .line 250
    .line 251
    move-result-object p1

    .line 252
    check-cast p1, Landroid/widget/TextView;

    .line 253
    .line 254
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->Q:Landroid/widget/TextView;

    .line 255
    .line 256
    const p1, 0x7f0a0140

    .line 257
    .line 258
    .line 259
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 260
    .line 261
    .line 262
    move-result-object p1

    .line 263
    check-cast p1, Landroid/widget/TextView;

    .line 264
    .line 265
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->R:Landroid/widget/TextView;

    .line 266
    .line 267
    invoke-static {p0}, Ly2/l;->k(Lh/l;)Ld0/D;

    .line 268
    .line 269
    .line 270
    move-result-object p1

    .line 271
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->S:Ld0/D;

    .line 272
    .line 273
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->I:Landroidx/media3/ui/PlayerView;

    .line 274
    .line 275
    const-string v6, "playerView"

    .line 276
    .line 277
    if-eqz p1, :cond_14

    .line 278
    .line 279
    invoke-virtual {p1, v4}, Landroidx/media3/ui/PlayerView;->setUseController(Z)V

    .line 280
    .line 281
    .line 282
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->I:Landroidx/media3/ui/PlayerView;

    .line 283
    .line 284
    if-eqz p1, :cond_13

    .line 285
    .line 286
    invoke-virtual {p1, v4}, Landroidx/media3/ui/PlayerView;->setShowBuffering(I)V

    .line 287
    .line 288
    .line 289
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->I:Landroidx/media3/ui/PlayerView;

    .line 290
    .line 291
    if-eqz p1, :cond_12

    .line 292
    .line 293
    iget v7, p0, Lcom/djchany/iptv/ui/LiveActivity;->e0:I

    .line 294
    .line 295
    invoke-virtual {p1, v7}, Landroidx/media3/ui/PlayerView;->setResizeMode(I)V

    .line 296
    .line 297
    .line 298
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->I:Landroidx/media3/ui/PlayerView;

    .line 299
    .line 300
    if-eqz p1, :cond_11

    .line 301
    .line 302
    iget-object v6, p0, Lcom/djchany/iptv/ui/LiveActivity;->S:Ld0/D;

    .line 303
    .line 304
    const-string v7, "player"

    .line 305
    .line 306
    if-eqz v6, :cond_10

    .line 307
    .line 308
    invoke-virtual {p1, v6}, Landroidx/media3/ui/PlayerView;->setPlayer(LV/N;)V

    .line 309
    .line 310
    .line 311
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->S:Ld0/D;

    .line 312
    .line 313
    if-eqz p1, :cond_f

    .line 314
    .line 315
    iget-object v6, p0, Lcom/djchany/iptv/ui/LiveActivity;->m0:LE1/F;

    .line 316
    .line 317
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 318
    .line 319
    .line 320
    iget-object p1, p1, Ld0/D;->l:LY/k;

    .line 321
    .line 322
    invoke-virtual {p1, v6}, LY/k;->a(Ljava/lang/Object;)V

    .line 323
    .line 324
    .line 325
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->G:Landroid/view/View;

    .line 326
    .line 327
    if-eqz p1, :cond_e

    .line 328
    .line 329
    new-instance v6, LE1/A;

    .line 330
    .line 331
    invoke-direct {v6, v4, p0}, LE1/A;-><init>(ILjava/lang/Object;)V

    .line 332
    .line 333
    .line 334
    invoke-virtual {p1, v6}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 335
    .line 336
    .line 337
    invoke-virtual {p0}, Lh/l;->getResources()Landroid/content/res/Resources;

    .line 338
    .line 339
    .line 340
    move-result-object p1

    .line 341
    const v6, 0x7f050002

    .line 342
    .line 343
    .line 344
    invoke-virtual {p1, v6}, Landroid/content/res/Resources;->getBoolean(I)Z

    .line 345
    .line 346
    .line 347
    move-result p1

    .line 348
    new-instance v6, LE1/n0;

    .line 349
    .line 350
    if-eqz p1, :cond_3

    .line 351
    .line 352
    const v7, 0x7f0d0038

    .line 353
    .line 354
    .line 355
    goto :goto_1

    .line 356
    :cond_3
    const v7, 0x7f0d0035

    .line 357
    .line 358
    .line 359
    :goto_1
    new-instance v8, LE1/w;

    .line 360
    .line 361
    invoke-direct {v8, p0, v4}, LE1/w;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 362
    .line 363
    .line 364
    const/high16 v9, 0x3f800000    # 1.0f

    .line 365
    .line 366
    invoke-direct {v6, v7, v9, v8}, LE1/n0;-><init>(IFLY1/q;)V

    .line 367
    .line 368
    .line 369
    iput-object v6, p0, Lcom/djchany/iptv/ui/LiveActivity;->T:LE1/n0;

    .line 370
    .line 371
    new-instance v7, LE1/x;

    .line 372
    .line 373
    invoke-direct {v7, p0, v4}, LE1/x;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 374
    .line 375
    .line 376
    iput-object v7, v6, LE1/n0;->h:LY1/p;

    .line 377
    .line 378
    new-instance v7, LE1/x;

    .line 379
    .line 380
    invoke-direct {v7, p0, v3}, LE1/x;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 381
    .line 382
    .line 383
    iput-object v7, v6, LE1/n0;->f:LY1/p;

    .line 384
    .line 385
    iget-object v6, p0, Lcom/djchany/iptv/ui/LiveActivity;->M:Landroidx/recyclerview/widget/RecyclerView;

    .line 386
    .line 387
    const-string v7, "rvCats"

    .line 388
    .line 389
    if-eqz v6, :cond_d

    .line 390
    .line 391
    new-instance v8, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 392
    .line 393
    xor-int/2addr p1, v3

    .line 394
    invoke-direct {v8, p1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    .line 395
    .line 396
    .line 397
    invoke-virtual {v6, v8}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Lh1/F;)V

    .line 398
    .line 399
    .line 400
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->M:Landroidx/recyclerview/widget/RecyclerView;

    .line 401
    .line 402
    if-eqz p1, :cond_c

    .line 403
    .line 404
    iget-object v6, p0, Lcom/djchany/iptv/ui/LiveActivity;->T:LE1/n0;

    .line 405
    .line 406
    if-eqz v6, :cond_b

    .line 407
    .line 408
    invoke-virtual {p1, v6}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Lh1/y;)V

    .line 409
    .line 410
    .line 411
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->M:Landroidx/recyclerview/widget/RecyclerView;

    .line 412
    .line 413
    if-eqz p1, :cond_a

    .line 414
    .line 415
    invoke-virtual {p1, v5}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Lh1/C;)V

    .line 416
    .line 417
    .line 418
    new-instance p1, LE1/n0;

    .line 419
    .line 420
    new-instance v6, LE1/w;

    .line 421
    .line 422
    invoke-direct {v6, p0, v3}, LE1/w;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 423
    .line 424
    .line 425
    const v7, 0x7f0d0036

    .line 426
    .line 427
    .line 428
    invoke-direct {p1, v7, v9, v6}, LE1/n0;-><init>(IFLY1/q;)V

    .line 429
    .line 430
    .line 431
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->U:LE1/n0;

    .line 432
    .line 433
    new-instance v6, LE1/x;

    .line 434
    .line 435
    invoke-direct {v6, p0, v2}, LE1/x;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 436
    .line 437
    .line 438
    iput-object v6, p1, LE1/n0;->h:LY1/p;

    .line 439
    .line 440
    new-instance v6, LE1/x;

    .line 441
    .line 442
    invoke-direct {v6, p0, v1}, LE1/x;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 443
    .line 444
    .line 445
    iput-object v6, p1, LE1/n0;->f:LY1/p;

    .line 446
    .line 447
    new-instance v6, LE1/x;

    .line 448
    .line 449
    invoke-direct {v6, p0, v0}, LE1/x;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 450
    .line 451
    .line 452
    iput-object v6, p1, LE1/n0;->g:LY1/p;

    .line 453
    .line 454
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->N:Landroidx/recyclerview/widget/RecyclerView;

    .line 455
    .line 456
    const-string v6, "rvChannels"

    .line 457
    .line 458
    if-eqz p1, :cond_9

    .line 459
    .line 460
    new-instance v7, Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 461
    .line 462
    invoke-direct {v7, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(I)V

    .line 463
    .line 464
    .line 465
    invoke-virtual {p1, v7}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Lh1/F;)V

    .line 466
    .line 467
    .line 468
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->N:Landroidx/recyclerview/widget/RecyclerView;

    .line 469
    .line 470
    if-eqz p1, :cond_8

    .line 471
    .line 472
    iget-object v7, p0, Lcom/djchany/iptv/ui/LiveActivity;->U:LE1/n0;

    .line 473
    .line 474
    if-eqz v7, :cond_7

    .line 475
    .line 476
    invoke-virtual {p1, v7}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Lh1/y;)V

    .line 477
    .line 478
    .line 479
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->N:Landroidx/recyclerview/widget/RecyclerView;

    .line 480
    .line 481
    if-eqz p1, :cond_6

    .line 482
    .line 483
    invoke-virtual {p1, v5}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Lh1/C;)V

    .line 484
    .line 485
    .line 486
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->H:Landroid/widget/FrameLayout;

    .line 487
    .line 488
    if-eqz p1, :cond_5

    .line 489
    .line 490
    new-instance v6, LE1/v;

    .line 491
    .line 492
    const/4 v7, 0x5

    .line 493
    invoke-direct {v6, p0, v7}, LE1/v;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 494
    .line 495
    .line 496
    invoke-virtual {p1, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 497
    .line 498
    .line 499
    const p1, 0x7f0a0046

    .line 500
    .line 501
    .line 502
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 503
    .line 504
    .line 505
    move-result-object p1

    .line 506
    new-instance v6, LE1/v;

    .line 507
    .line 508
    invoke-direct {v6, p0, v4}, LE1/v;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 509
    .line 510
    .line 511
    invoke-virtual {p1, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 512
    .line 513
    .line 514
    const p1, 0x7f0a004c

    .line 515
    .line 516
    .line 517
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 518
    .line 519
    .line 520
    move-result-object p1

    .line 521
    new-instance v6, LE1/v;

    .line 522
    .line 523
    invoke-direct {v6, p0, v3}, LE1/v;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 524
    .line 525
    .line 526
    invoke-virtual {p1, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 527
    .line 528
    .line 529
    const p1, 0x7f0a004a

    .line 530
    .line 531
    .line 532
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 533
    .line 534
    .line 535
    move-result-object p1

    .line 536
    new-instance v6, LE1/v;

    .line 537
    .line 538
    invoke-direct {v6, p0, v2}, LE1/v;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 539
    .line 540
    .line 541
    invoke-virtual {p1, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 542
    .line 543
    .line 544
    const p1, 0x7f0a0044

    .line 545
    .line 546
    .line 547
    invoke-virtual {p0, p1}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 548
    .line 549
    .line 550
    move-result-object p1

    .line 551
    new-instance v2, LE1/v;

    .line 552
    .line 553
    invoke-direct {v2, p0, v1}, LE1/v;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 554
    .line 555
    .line 556
    invoke-virtual {p1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 557
    .line 558
    .line 559
    iget-object p1, p0, Lb/l;->w:LM1/h;

    .line 560
    .line 561
    invoke-virtual {p1}, LM1/h;->getValue()Ljava/lang/Object;

    .line 562
    .line 563
    .line 564
    move-result-object p1

    .line 565
    check-cast p1, Lb/B;

    .line 566
    .line 567
    new-instance v1, LE1/B;

    .line 568
    .line 569
    invoke-direct {v1, v4, p0}, LE1/B;-><init>(ILjava/lang/Object;)V

    .line 570
    .line 571
    .line 572
    const-string v2, "<this>"

    .line 573
    .line 574
    invoke-static {p1, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 575
    .line 576
    .line 577
    new-instance v2, LR/m;

    .line 578
    .line 579
    invoke-direct {v2, v3, v1}, LR/m;-><init>(ZLE1/B;)V

    .line 580
    .line 581
    .line 582
    invoke-virtual {p1, p0, v2}, Lb/B;->a(Landroidx/lifecycle/u;LR/m;)V

    .line 583
    .line 584
    .line 585
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->R:Landroid/widget/TextView;

    .line 586
    .line 587
    if-eqz p1, :cond_4

    .line 588
    .line 589
    new-instance v1, LE1/v;

    .line 590
    .line 591
    invoke-direct {v1, p0, v0}, LE1/v;-><init>(Lcom/djchany/iptv/ui/LiveActivity;I)V

    .line 592
    .line 593
    .line 594
    invoke-virtual {p1, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 595
    .line 596
    .line 597
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/LiveActivity;->u()V

    .line 598
    .line 599
    .line 600
    return-void

    .line 601
    :cond_4
    const-string p1, "tvMsg"

    .line 602
    .line 603
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 604
    .line 605
    .line 606
    throw v5

    .line 607
    :cond_5
    const-string p1, "playerFrame"

    .line 608
    .line 609
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 610
    .line 611
    .line 612
    throw v5

    .line 613
    :cond_6
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 614
    .line 615
    .line 616
    throw v5

    .line 617
    :cond_7
    const-string p1, "chAdapter"

    .line 618
    .line 619
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 620
    .line 621
    .line 622
    throw v5

    .line 623
    :cond_8
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 624
    .line 625
    .line 626
    throw v5

    .line 627
    :cond_9
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 628
    .line 629
    .line 630
    throw v5

    .line 631
    :cond_a
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 632
    .line 633
    .line 634
    throw v5

    .line 635
    :cond_b
    const-string p1, "catAdapter"

    .line 636
    .line 637
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 638
    .line 639
    .line 640
    throw v5

    .line 641
    :cond_c
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 642
    .line 643
    .line 644
    throw v5

    .line 645
    :cond_d
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 646
    .line 647
    .line 648
    throw v5

    .line 649
    :cond_e
    const-string p1, "previewSlot"

    .line 650
    .line 651
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 652
    .line 653
    .line 654
    throw v5

    .line 655
    :cond_f
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 656
    .line 657
    .line 658
    throw v5

    .line 659
    :cond_10
    invoke-static {v7}, LZ1/g;->h(Ljava/lang/String;)V

    .line 660
    .line 661
    .line 662
    throw v5

    .line 663
    :cond_11
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 664
    .line 665
    .line 666
    throw v5

    .line 667
    :cond_12
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 668
    .line 669
    .line 670
    throw v5

    .line 671
    :cond_13
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 672
    .line 673
    .line 674
    throw v5

    .line 675
    :cond_14
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 676
    .line 677
    .line 678
    throw v5

    .line 679
    :cond_15
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 680
    .line 681
    .line 682
    throw v5

    .line 683
    :cond_16
    invoke-static {v6}, LZ1/g;->h(Ljava/lang/String;)V

    .line 684
    .line 685
    .line 686
    throw v5
.end method

.method public final onDestroy()V
    .locals 2

    .line 1
    invoke-super {p0}, Lh/l;->onDestroy()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->f0:Landroid/os/Handler;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->S:Ld0/D;

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    invoke-virtual {v0}, Ld0/D;->O()V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method

.method public final onStart()V
    .locals 3

    .line 1
    invoke-super {p0}, Lh/l;->onStart()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->S:Ld0/D;

    .line 5
    .line 6
    if-eqz v0, :cond_2

    .line 7
    .line 8
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 9
    .line 10
    if-eqz v1, :cond_2

    .line 11
    .line 12
    invoke-virtual {v0}, Ld0/D;->G()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    const/4 v1, 0x1

    .line 17
    if-ne v0, v1, :cond_2

    .line 18
    .line 19
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->S:Ld0/D;

    .line 20
    .line 21
    const/4 v1, 0x0

    .line 22
    const-string v2, "player"

    .line 23
    .line 24
    if-eqz v0, :cond_1

    .line 25
    .line 26
    invoke-virtual {v0}, Ld0/D;->N()V

    .line 27
    .line 28
    .line 29
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->S:Ld0/D;

    .line 30
    .line 31
    if-eqz v0, :cond_0

    .line 32
    .line 33
    invoke-virtual {v0}, LB0/e;->j()V

    .line 34
    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    throw v1

    .line 41
    :cond_1
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    throw v1

    .line 45
    :cond_2
    :goto_0
    return-void
.end method

.method public final onStop()V
    .locals 5

    .line 1
    invoke-super {p0}, Lh/l;->onStop()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->f0:Landroid/os/Handler;

    .line 5
    .line 6
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->j0:LE1/y;

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->S:Ld0/D;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    invoke-virtual {v0}, Ld0/D;->d0()V

    .line 16
    .line 17
    .line 18
    iget-object v1, v0, Ld0/D;->B:Ld0/e;

    .line 19
    .line 20
    invoke-virtual {v0}, Ld0/D;->F()Z

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    const/4 v3, 0x1

    .line 25
    invoke-virtual {v1, v3, v2}, Ld0/e;->c(IZ)I

    .line 26
    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    invoke-virtual {v0, v1}, Ld0/D;->Y(Ld0/n;)V

    .line 30
    .line 31
    .line 32
    new-instance v1, LX/c;

    .line 33
    .line 34
    sget-object v2, LG1/Y;->k:LG1/Y;

    .line 35
    .line 36
    iget-object v3, v0, Ld0/D;->g0:Ld0/a0;

    .line 37
    .line 38
    iget-wide v3, v3, Ld0/a0;->s:J

    .line 39
    .line 40
    invoke-direct {v1, v2}, LX/c;-><init>(Ljava/util/List;)V

    .line 41
    .line 42
    .line 43
    iput-object v1, v0, Ld0/D;->a0:LX/c;

    .line 44
    .line 45
    :cond_0
    return-void
.end method

.method public final q(LD1/n;)V
    .locals 9

    .line 1
    const v0, 0x7f0a00b2

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, v0}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    const-string v1, "findViewById(...)"

    .line 9
    .line 10
    invoke-static {v0, v1}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    check-cast v0, Landroid/widget/ImageView;

    .line 14
    .line 15
    iget-object v1, p1, LD1/n;->d:Ljava/lang/String;

    .line 16
    .line 17
    const v2, 0x7f0800c9

    .line 18
    .line 19
    .line 20
    invoke-static {v0, v1, v2}, LE1/r0;->d(Landroid/widget/ImageView;Ljava/lang/String;I)V

    .line 21
    .line 22
    .line 23
    const v0, 0x7f0a0146

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0, v0}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    check-cast v0, Landroid/widget/TextView;

    .line 31
    .line 32
    iget v1, p1, LD1/n;->b:I

    .line 33
    .line 34
    iget-object v2, p1, LD1/n;->c:Ljava/lang/String;

    .line 35
    .line 36
    if-lez v1, :cond_0

    .line 37
    .line 38
    new-instance v3, Ljava/lang/StringBuilder;

    .line 39
    .line 40
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    const-string v1, "  "

    .line 47
    .line 48
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 49
    .line 50
    .line 51
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    :cond_0
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 59
    .line 60
    .line 61
    const v0, 0x7f0a0148

    .line 62
    .line 63
    .line 64
    invoke-virtual {p0, v0}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    move-object v4, v0

    .line 69
    check-cast v4, Landroid/widget/TextView;

    .line 70
    .line 71
    const v0, 0x7f0a0147

    .line 72
    .line 73
    .line 74
    invoke-virtual {p0, v0}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    move-object v6, v0

    .line 79
    check-cast v6, Landroid/widget/TextView;

    .line 80
    .line 81
    const v0, 0x7f0a00d4

    .line 82
    .line 83
    .line 84
    invoke-virtual {p0, v0}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    move-object v5, v0

    .line 89
    check-cast v5, Landroid/widget/ProgressBar;

    .line 90
    .line 91
    const-string v0, ""

    .line 92
    .line 93
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 97
    .line 98
    .line 99
    const/4 v0, 0x4

    .line 100
    invoke-virtual {v5, v0}, Landroid/view/View;->setVisibility(I)V

    .line 101
    .line 102
    .line 103
    invoke-static {p0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 104
    .line 105
    .line 106
    move-result-object v0

    .line 107
    new-instance v8, LE1/D;

    .line 108
    .line 109
    const/4 v7, 0x0

    .line 110
    move-object v1, v8

    .line 111
    move-object v2, p1

    .line 112
    move-object v3, p0

    .line 113
    invoke-direct/range {v1 .. v7}, LE1/D;-><init>(LD1/n;Lcom/djchany/iptv/ui/LiveActivity;Landroid/widget/TextView;Landroid/widget/ProgressBar;Landroid/widget/TextView;LQ1/d;)V

    .line 114
    .line 115
    .line 116
    const/4 p1, 0x3

    .line 117
    const/4 v1, 0x0

    .line 118
    invoke-static {v0, v1, v8, p1}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 119
    .line 120
    .line 121
    return-void
.end method

.method public final r()V
    .locals 4

    .line 1
    iget v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->e0:I

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    const/4 v2, 0x3

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    if-eq v0, v2, :cond_0

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const/4 v0, 0x4

    .line 12
    goto :goto_0

    .line 13
    :cond_1
    const/4 v0, 0x3

    .line 14
    :goto_0
    iput v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->e0:I

    .line 15
    .line 16
    iget-object v3, p0, Lcom/djchany/iptv/ui/LiveActivity;->I:Landroidx/media3/ui/PlayerView;

    .line 17
    .line 18
    if-eqz v3, :cond_4

    .line 19
    .line 20
    invoke-virtual {v3, v0}, Landroidx/media3/ui/PlayerView;->setResizeMode(I)V

    .line 21
    .line 22
    .line 23
    iget v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->e0:I

    .line 24
    .line 25
    if-eq v0, v2, :cond_3

    .line 26
    .line 27
    if-eq v0, v1, :cond_2

    .line 28
    .line 29
    const-string v0, "Imagen: ajustar"

    .line 30
    .line 31
    goto :goto_1

    .line 32
    :cond_2
    const-string v0, "Imagen: zoom"

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_3
    const-string v0, "Imagen: estirar"

    .line 36
    .line 37
    :goto_1
    invoke-static {p0, v0}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :cond_4
    const-string v0, "playerView"

    .line 42
    .line 43
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    const/4 v0, 0x0

    .line 47
    throw v0
.end method

.method public final s()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->c0:Z

    .line 8
    .line 9
    invoke-static {}, Ly2/l;->N()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_1

    .line 14
    .line 15
    const/4 v1, 0x6

    .line 16
    invoke-virtual {p0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 17
    .line 18
    .line 19
    :cond_1
    invoke-static {p0, v0}, Ly2/l;->H(Lcom/djchany/iptv/ui/LiveActivity;Z)V

    .line 20
    .line 21
    .line 22
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->F:Landroid/view/View;

    .line 23
    .line 24
    const/4 v1, 0x0

    .line 25
    if-eqz v0, :cond_3

    .line 26
    .line 27
    const/4 v2, 0x4

    .line 28
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 29
    .line 30
    .line 31
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->H:Landroid/widget/FrameLayout;

    .line 32
    .line 33
    if-eqz v0, :cond_2

    .line 34
    .line 35
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 36
    .line 37
    const/4 v2, -0x1

    .line 38
    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/LiveActivity;->B()V

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    :cond_2
    const-string v0, "playerFrame"

    .line 49
    .line 50
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    throw v1

    .line 54
    :cond_3
    const-string v0, "panes"

    .line 55
    .line 56
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    throw v1
.end method

.method public final t()V
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->c0:Z

    .line 3
    .line 4
    invoke-static {}, Ly2/l;->N()Z

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    invoke-static {p0}, Ly2/l;->f(Lh/l;)V

    .line 11
    .line 12
    .line 13
    invoke-static {p0, v0}, Ly2/l;->H(Lcom/djchany/iptv/ui/LiveActivity;Z)V

    .line 14
    .line 15
    .line 16
    :cond_0
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->f0:Landroid/os/Handler;

    .line 17
    .line 18
    iget-object v2, p0, Lcom/djchany/iptv/ui/LiveActivity;->i0:LE1/y;

    .line 19
    .line 20
    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 21
    .line 22
    .line 23
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->O:Landroid/widget/LinearLayout;

    .line 24
    .line 25
    const/4 v2, 0x0

    .line 26
    if-eqz v1, :cond_9

    .line 27
    .line 28
    const/16 v3, 0x8

    .line 29
    .line 30
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 31
    .line 32
    .line 33
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->P:Landroid/view/View;

    .line 34
    .line 35
    if-eqz v1, :cond_8

    .line 36
    .line 37
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 38
    .line 39
    .line 40
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->F:Landroid/view/View;

    .line 41
    .line 42
    if-eqz v1, :cond_7

    .line 43
    .line 44
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Lcom/djchany/iptv/ui/LiveActivity;->C()V

    .line 48
    .line 49
    .line 50
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 51
    .line 52
    if-eqz v1, :cond_6

    .line 53
    .line 54
    invoke-virtual {p0, v1}, Lcom/djchany/iptv/ui/LiveActivity;->A(LD1/n;)V

    .line 55
    .line 56
    .line 57
    iget-object v3, p0, Lcom/djchany/iptv/ui/LiveActivity;->Y:Ljava/util/List;

    .line 58
    .line 59
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 60
    .line 61
    .line 62
    move-result-object v3

    .line 63
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 64
    .line 65
    .line 66
    move-result v4

    .line 67
    if-eqz v4, :cond_2

    .line 68
    .line 69
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object v4

    .line 73
    check-cast v4, LD1/n;

    .line 74
    .line 75
    iget v4, v4, LD1/n;->a:I

    .line 76
    .line 77
    iget v5, v1, LD1/n;->a:I

    .line 78
    .line 79
    if-ne v4, v5, :cond_1

    .line 80
    .line 81
    goto :goto_1

    .line 82
    :cond_1
    add-int/lit8 v0, v0, 0x1

    .line 83
    .line 84
    goto :goto_0

    .line 85
    :cond_2
    const/4 v0, -0x1

    .line 86
    :goto_1
    invoke-static {}, Ly2/l;->N()Z

    .line 87
    .line 88
    .line 89
    move-result v1

    .line 90
    const-string v3, "rvChannels"

    .line 91
    .line 92
    if-nez v1, :cond_4

    .line 93
    .line 94
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->N:Landroidx/recyclerview/widget/RecyclerView;

    .line 95
    .line 96
    if-eqz v1, :cond_3

    .line 97
    .line 98
    invoke-static {v1, v0}, Landroid/support/v4/media/session/b;->t(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 99
    .line 100
    .line 101
    goto :goto_2

    .line 102
    :cond_3
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    throw v2

    .line 106
    :cond_4
    if-ltz v0, :cond_6

    .line 107
    .line 108
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->N:Landroidx/recyclerview/widget/RecyclerView;

    .line 109
    .line 110
    if-eqz v1, :cond_5

    .line 111
    .line 112
    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->a0(I)V

    .line 113
    .line 114
    .line 115
    goto :goto_2

    .line 116
    :cond_5
    invoke-static {v3}, LZ1/g;->h(Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    throw v2

    .line 120
    :cond_6
    :goto_2
    return-void

    .line 121
    :cond_7
    const-string v0, "panes"

    .line 122
    .line 123
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    throw v2

    .line 127
    :cond_8
    const-string v0, "touchBar"

    .line 128
    .line 129
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    throw v2

    .line 133
    :cond_9
    const-string v0, "overlay"

    .line 134
    .line 135
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    throw v2
.end method

.method public final u()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->R:Landroid/widget/TextView;

    .line 2
    .line 3
    const-string v1, "tvMsg"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    if-eqz v0, :cond_1

    .line 7
    .line 8
    const/4 v3, 0x0

    .line 9
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->R:Landroid/widget/TextView;

    .line 13
    .line 14
    if-eqz v0, :cond_0

    .line 15
    .line 16
    const-string v1, "Cargando canales\u2026"

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 19
    .line 20
    .line 21
    invoke-static {p0}, Landroidx/lifecycle/H;->d(Landroidx/lifecycle/u;)Landroidx/lifecycle/p;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    new-instance v1, LE1/E;

    .line 26
    .line 27
    invoke-direct {v1, p0, v2}, LE1/E;-><init>(Lcom/djchany/iptv/ui/LiveActivity;LQ1/d;)V

    .line 28
    .line 29
    .line 30
    const/4 v3, 0x3

    .line 31
    invoke-static {v0, v2, v1, v3}, Li2/u;->l(Li2/r;Lj2/c;LY1/p;I)Li2/f0;

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :cond_0
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    throw v2

    .line 39
    :cond_1
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    throw v2
.end method

.method public final v(I)V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->k0:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x5

    .line 8
    if-lt v0, v1, :cond_0

    .line 9
    .line 10
    const-string v0, ""

    .line 11
    .line 12
    iput-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->k0:Ljava/lang/String;

    .line 13
    .line 14
    :cond_0
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->k0:Ljava/lang/String;

    .line 15
    .line 16
    new-instance v1, Ljava/lang/StringBuilder;

    .line 17
    .line 18
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->k0:Ljava/lang/String;

    .line 32
    .line 33
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->Q:Landroid/widget/TextView;

    .line 34
    .line 35
    const/4 v1, 0x0

    .line 36
    const-string v2, "tvZap"

    .line 37
    .line 38
    if-eqz v0, :cond_2

    .line 39
    .line 40
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 41
    .line 42
    .line 43
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->Q:Landroid/widget/TextView;

    .line 44
    .line 45
    if-eqz p1, :cond_1

    .line 46
    .line 47
    const/4 v0, 0x0

    .line 48
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 49
    .line 50
    .line 51
    iget-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->f0:Landroid/os/Handler;

    .line 52
    .line 53
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->l0:LE1/y;

    .line 54
    .line 55
    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 56
    .line 57
    .line 58
    const-wide/16 v1, 0x5dc

    .line 59
    .line 60
    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 61
    .line 62
    .line 63
    return-void

    .line 64
    :cond_1
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    throw v1

    .line 68
    :cond_2
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    throw v1
.end method

.method public final w(LD1/n;)V
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    if-eqz v2, :cond_0

    .line 9
    .line 10
    iget v2, v2, LD1/n;->a:I

    .line 11
    .line 12
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    move-object v2, v3

    .line 18
    :goto_0
    iput-object v1, v0, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 19
    .line 20
    const/4 v4, 0x0

    .line 21
    iput v4, v0, Lcom/djchany/iptv/ui/LiveActivity;->d0:I

    .line 22
    .line 23
    iget-object v4, v0, Lcom/djchany/iptv/ui/LiveActivity;->f0:Landroid/os/Handler;

    .line 24
    .line 25
    iget-object v5, v0, Lcom/djchany/iptv/ui/LiveActivity;->j0:LE1/y;

    .line 26
    .line 27
    invoke-virtual {v4, v5}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, v2}, Lcom/djchany/iptv/ui/LiveActivity;->y(Ljava/lang/Integer;)V

    .line 31
    .line 32
    .line 33
    iget v2, v1, LD1/n;->a:I

    .line 34
    .line 35
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 36
    .line 37
    .line 38
    move-result-object v2

    .line 39
    invoke-virtual {v0, v2}, Lcom/djchany/iptv/ui/LiveActivity;->y(Ljava/lang/Integer;)V

    .line 40
    .line 41
    .line 42
    const v2, 0x7f0a014a

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, v2}, Lh/l;->findViewById(I)Landroid/view/View;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    const/16 v4, 0x8

    .line 50
    .line 51
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 52
    .line 53
    .line 54
    sget-object v2, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 55
    .line 56
    const-string v5, "sp"

    .line 57
    .line 58
    if-eqz v2, :cond_d

    .line 59
    .line 60
    const-string v6, "live_fmt"

    .line 61
    .line 62
    const-string v7, "ts"

    .line 63
    .line 64
    invoke-interface {v2, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v2

    .line 68
    if-nez v2, :cond_1

    .line 69
    .line 70
    goto :goto_1

    .line 71
    :cond_1
    move-object v7, v2

    .line 72
    :goto_1
    new-instance v2, LV/r;

    .line 73
    .line 74
    invoke-direct {v2}, LV/r;-><init>()V

    .line 75
    .line 76
    .line 77
    new-instance v6, LB2/a;

    .line 78
    .line 79
    invoke-direct {v6}, LB2/a;-><init>()V

    .line 80
    .line 81
    .line 82
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    .line 83
    .line 84
    .line 85
    move-result-object v12

    .line 86
    sget-object v13, LG1/Y;->k:LG1/Y;

    .line 87
    .line 88
    new-instance v6, LV/u;

    .line 89
    .line 90
    invoke-direct {v6}, LV/u;-><init>()V

    .line 91
    .line 92
    .line 93
    sget-object v20, LV/x;->a:LV/x;

    .line 94
    .line 95
    sget-object v8, LD1/F;->a:LD1/F;

    .line 96
    .line 97
    invoke-static {}, LD1/F;->g()LB/g;

    .line 98
    .line 99
    .line 100
    move-result-object v8

    .line 101
    iget-object v9, v8, LB/g;->h:Ljava/lang/Object;

    .line 102
    .line 103
    check-cast v9, Ljava/lang/String;

    .line 104
    .line 105
    invoke-static {v9}, LB/g;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v9

    .line 109
    iget-object v10, v8, LB/g;->i:Ljava/lang/Object;

    .line 110
    .line 111
    check-cast v10, Ljava/lang/String;

    .line 112
    .line 113
    invoke-static {v10}, LB/g;->n(Ljava/lang/String;)Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v10

    .line 117
    new-instance v11, Ljava/lang/StringBuilder;

    .line 118
    .line 119
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 120
    .line 121
    .line 122
    iget-object v8, v8, LB/g;->j:Ljava/lang/Object;

    .line 123
    .line 124
    check-cast v8, Ljava/lang/String;

    .line 125
    .line 126
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    const-string v8, "/live/"

    .line 130
    .line 131
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 135
    .line 136
    .line 137
    const-string v8, "/"

    .line 138
    .line 139
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 143
    .line 144
    .line 145
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 146
    .line 147
    .line 148
    iget v14, v1, LD1/n;->a:I

    .line 149
    .line 150
    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 151
    .line 152
    .line 153
    const-string v8, "."

    .line 154
    .line 155
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v8

    .line 165
    if-nez v8, :cond_2

    .line 166
    .line 167
    move-object v9, v3

    .line 168
    goto :goto_2

    .line 169
    :cond_2
    invoke-static {v8}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 170
    .line 171
    .line 172
    move-result-object v8

    .line 173
    move-object v9, v8

    .line 174
    :goto_2
    invoke-static {v14}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v16

    .line 178
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 179
    .line 180
    .line 181
    const-string v8, "m3u8"

    .line 182
    .line 183
    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 184
    .line 185
    .line 186
    move-result v7

    .line 187
    if-eqz v7, :cond_3

    .line 188
    .line 189
    const-string v7, "application/x-mpegURL"

    .line 190
    .line 191
    move-object v10, v7

    .line 192
    goto :goto_3

    .line 193
    :cond_3
    move-object v10, v3

    .line 194
    :goto_3
    const/4 v11, 0x0

    .line 195
    if-eqz v9, :cond_4

    .line 196
    .line 197
    new-instance v7, LV/w;

    .line 198
    .line 199
    const-wide v17, -0x7fffffffffffffffL    # -4.9E-324

    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    move-object v8, v7

    .line 205
    move/from16 v21, v14

    .line 206
    .line 207
    move-wide/from16 v14, v17

    .line 208
    .line 209
    invoke-direct/range {v8 .. v15}, LV/w;-><init>(Landroid/net/Uri;Ljava/lang/String;Landroid/support/v4/media/session/b;Ljava/util/List;LG1/G;J)V

    .line 210
    .line 211
    .line 212
    move-object/from16 v17, v7

    .line 213
    .line 214
    goto :goto_4

    .line 215
    :cond_4
    move/from16 v21, v14

    .line 216
    .line 217
    move-object/from16 v17, v11

    .line 218
    .line 219
    :goto_4
    new-instance v7, LV/z;

    .line 220
    .line 221
    new-instance v8, LV/t;

    .line 222
    .line 223
    invoke-direct {v8, v2}, LV/s;-><init>(LV/r;)V

    .line 224
    .line 225
    .line 226
    new-instance v2, LV/v;

    .line 227
    .line 228
    invoke-direct {v2, v6}, LV/v;-><init>(LV/u;)V

    .line 229
    .line 230
    .line 231
    sget-object v19, LV/C;->B:LV/C;

    .line 232
    .line 233
    move-object v14, v7

    .line 234
    move-object/from16 v15, v16

    .line 235
    .line 236
    move-object/from16 v16, v8

    .line 237
    .line 238
    move-object/from16 v18, v2

    .line 239
    .line 240
    invoke-direct/range {v14 .. v20}, LV/z;-><init>(Ljava/lang/String;LV/t;LV/w;LV/v;LV/C;LV/x;)V

    .line 241
    .line 242
    .line 243
    iget-object v9, v0, Lcom/djchany/iptv/ui/LiveActivity;->S:Ld0/D;

    .line 244
    .line 245
    const-string v2, "player"

    .line 246
    .line 247
    if-eqz v9, :cond_c

    .line 248
    .line 249
    invoke-static {v7}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    .line 250
    .line 251
    .line 252
    move-result-object v6

    .line 253
    invoke-virtual {v9}, Ld0/D;->d0()V

    .line 254
    .line 255
    .line 256
    invoke-virtual {v9, v6}, Ld0/D;->s(Ljava/util/List;)Ljava/util/ArrayList;

    .line 257
    .line 258
    .line 259
    move-result-object v10

    .line 260
    invoke-virtual {v9}, Ld0/D;->d0()V

    .line 261
    .line 262
    .line 263
    const/4 v11, -0x1

    .line 264
    const-wide v12, -0x7fffffffffffffffL    # -4.9E-324

    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    const/4 v14, 0x1

    .line 270
    invoke-virtual/range {v9 .. v14}, Ld0/D;->S(Ljava/util/ArrayList;IJZ)V

    .line 271
    .line 272
    .line 273
    iget-object v6, v0, Lcom/djchany/iptv/ui/LiveActivity;->S:Ld0/D;

    .line 274
    .line 275
    if-eqz v6, :cond_b

    .line 276
    .line 277
    invoke-virtual {v6}, Ld0/D;->N()V

    .line 278
    .line 279
    .line 280
    iget-object v6, v0, Lcom/djchany/iptv/ui/LiveActivity;->S:Ld0/D;

    .line 281
    .line 282
    if-eqz v6, :cond_a

    .line 283
    .line 284
    invoke-virtual {v6}, LB0/e;->j()V

    .line 285
    .line 286
    .line 287
    iget-object v2, v0, Lcom/djchany/iptv/ui/LiveActivity;->K:Landroid/widget/TextView;

    .line 288
    .line 289
    if-eqz v2, :cond_9

    .line 290
    .line 291
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 292
    .line 293
    .line 294
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 295
    .line 296
    .line 297
    move-result-object v2

    .line 298
    invoke-static {v2}, Ly2/l;->O(Ljava/lang/Object;)Ljava/util/List;

    .line 299
    .line 300
    .line 301
    move-result-object v2

    .line 302
    invoke-static {}, Ly2/l;->R()Ljava/util/ArrayList;

    .line 303
    .line 304
    .line 305
    move-result-object v4

    .line 306
    new-instance v6, Ljava/util/ArrayList;

    .line 307
    .line 308
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 309
    .line 310
    .line 311
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 312
    .line 313
    .line 314
    move-result-object v4

    .line 315
    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 316
    .line 317
    .line 318
    move-result v7

    .line 319
    if-eqz v7, :cond_6

    .line 320
    .line 321
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 322
    .line 323
    .line 324
    move-result-object v7

    .line 325
    move-object v8, v7

    .line 326
    check-cast v8, Ljava/lang/Number;

    .line 327
    .line 328
    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    .line 329
    .line 330
    .line 331
    move-result v8

    .line 332
    move/from16 v9, v21

    .line 333
    .line 334
    if-eq v8, v9, :cond_5

    .line 335
    .line 336
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 337
    .line 338
    .line 339
    :cond_5
    move/from16 v21, v9

    .line 340
    .line 341
    goto :goto_5

    .line 342
    :cond_6
    invoke-static {v2, v6}, LN1/i;->F0(Ljava/util/List;Ljava/lang/Iterable;)Ljava/util/ArrayList;

    .line 343
    .line 344
    .line 345
    move-result-object v2

    .line 346
    const/16 v4, 0x1e

    .line 347
    .line 348
    invoke-static {v4, v2}, LN1/i;->I0(ILjava/util/List;)Ljava/util/List;

    .line 349
    .line 350
    .line 351
    move-result-object v6

    .line 352
    sget-object v2, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 353
    .line 354
    if-eqz v2, :cond_8

    .line 355
    .line 356
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 357
    .line 358
    .line 359
    move-result-object v2

    .line 360
    invoke-static {}, Ly2/l;->F()Ljava/lang/String;

    .line 361
    .line 362
    .line 363
    move-result-object v3

    .line 364
    const-string v4, "recent_"

    .line 365
    .line 366
    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 367
    .line 368
    .line 369
    move-result-object v3

    .line 370
    const/4 v9, 0x0

    .line 371
    const/16 v11, 0x3e

    .line 372
    .line 373
    const-string v7, ","

    .line 374
    .line 375
    const/4 v8, 0x0

    .line 376
    const/4 v10, 0x0

    .line 377
    invoke-static/range {v6 .. v11}, LN1/i;->D0(Ljava/util/Collection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;LN1/a;I)Ljava/lang/String;

    .line 378
    .line 379
    .line 380
    move-result-object v4

    .line 381
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 382
    .line 383
    .line 384
    move-result-object v2

    .line 385
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 386
    .line 387
    .line 388
    iget-boolean v2, v0, Lcom/djchany/iptv/ui/LiveActivity;->c0:Z

    .line 389
    .line 390
    if-nez v2, :cond_7

    .line 391
    .line 392
    invoke-virtual/range {p0 .. p1}, Lcom/djchany/iptv/ui/LiveActivity;->A(LD1/n;)V

    .line 393
    .line 394
    .line 395
    :cond_7
    invoke-virtual/range {p0 .. p1}, Lcom/djchany/iptv/ui/LiveActivity;->q(LD1/n;)V

    .line 396
    .line 397
    .line 398
    return-void

    .line 399
    :cond_8
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 400
    .line 401
    .line 402
    throw v3

    .line 403
    :cond_9
    const-string v1, "tvStatus"

    .line 404
    .line 405
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 406
    .line 407
    .line 408
    throw v3

    .line 409
    :cond_a
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 410
    .line 411
    .line 412
    throw v3

    .line 413
    :cond_b
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 414
    .line 415
    .line 416
    throw v3

    .line 417
    :cond_c
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 418
    .line 419
    .line 420
    throw v3

    .line 421
    :cond_d
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 422
    .line 423
    .line 424
    throw v3
.end method

.method public final x()V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->Z:LD1/n;

    .line 2
    .line 3
    if-eqz v0, :cond_3

    .line 4
    .line 5
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->N:Landroidx/recyclerview/widget/RecyclerView;

    .line 6
    .line 7
    if-eqz v1, :cond_2

    .line 8
    .line 9
    iget-object v2, p0, Lcom/djchany/iptv/ui/LiveActivity;->Y:Ljava/util/List;

    .line 10
    .line 11
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    const/4 v3, 0x0

    .line 16
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 17
    .line 18
    .line 19
    move-result v4

    .line 20
    if-eqz v4, :cond_1

    .line 21
    .line 22
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v4

    .line 26
    check-cast v4, LD1/n;

    .line 27
    .line 28
    iget v4, v4, LD1/n;->a:I

    .line 29
    .line 30
    iget v5, v0, LD1/n;->a:I

    .line 31
    .line 32
    if-ne v4, v5, :cond_0

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    const/4 v3, -0x1

    .line 39
    :goto_1
    invoke-static {v1, v3}, Landroid/support/v4/media/session/b;->t(Landroidx/recyclerview/widget/RecyclerView;I)V

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :cond_2
    const-string v0, "rvChannels"

    .line 44
    .line 45
    invoke-static {v0}, LZ1/g;->h(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    const/4 v0, 0x0

    .line 49
    throw v0

    .line 50
    :cond_3
    return-void
.end method

.method public final y(Ljava/lang/Integer;)V
    .locals 5

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    return-void

    .line 4
    :cond_0
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->U:LE1/n0;

    .line 5
    .line 6
    if-eqz v0, :cond_3

    .line 7
    .line 8
    iget-object v1, p0, Lcom/djchany/iptv/ui/LiveActivity;->Y:Ljava/util/List;

    .line 9
    .line 10
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    const/4 v2, 0x0

    .line 15
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 16
    .line 17
    .line 18
    move-result v3

    .line 19
    if-eqz v3, :cond_2

    .line 20
    .line 21
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v3

    .line 25
    check-cast v3, LD1/n;

    .line 26
    .line 27
    iget v3, v3, LD1/n;->a:I

    .line 28
    .line 29
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 30
    .line 31
    .line 32
    move-result v4

    .line 33
    if-ne v3, v4, :cond_1

    .line 34
    .line 35
    goto :goto_1

    .line 36
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_2
    const/4 v2, -0x1

    .line 40
    :goto_1
    invoke-virtual {v0, v2}, LE1/n0;->e(I)V

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    :cond_3
    const-string p1, "chAdapter"

    .line 45
    .line 46
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    const/4 p1, 0x0

    .line 50
    throw p1
.end method

.method public final z(Ljava/lang/String;)V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->W:Ljava/lang/Object;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/4 v1, 0x0

    .line 8
    const/4 v2, 0x0

    .line 9
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v3

    .line 13
    const/4 v4, -0x1

    .line 14
    if-eqz v3, :cond_1

    .line 15
    .line 16
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    check-cast v3, LE1/C;

    .line 21
    .line 22
    iget-object v3, v3, LE1/C;->a:Ljava/lang/String;

    .line 23
    .line 24
    iget-object v5, p0, Lcom/djchany/iptv/ui/LiveActivity;->X:Ljava/lang/String;

    .line 25
    .line 26
    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    if-eqz v3, :cond_0

    .line 31
    .line 32
    goto :goto_1

    .line 33
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    const/4 v2, -0x1

    .line 37
    :goto_1
    iput-object p1, p0, Lcom/djchany/iptv/ui/LiveActivity;->X:Ljava/lang/String;

    .line 38
    .line 39
    const-string v0, "__"

    .line 40
    .line 41
    invoke-static {p1, v0, v1}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    const/4 v3, 0x0

    .line 46
    if-nez v0, :cond_3

    .line 47
    .line 48
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 49
    .line 50
    if-eqz v0, :cond_2

    .line 51
    .line 52
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    invoke-static {}, Ly2/l;->F()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v5

    .line 60
    const-string v6, "last_cat_"

    .line 61
    .line 62
    invoke-virtual {v6, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v5

    .line 66
    invoke-interface {v0, v5, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 71
    .line 72
    .line 73
    goto :goto_2

    .line 74
    :cond_2
    const-string p1, "sp"

    .line 75
    .line 76
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    throw v3

    .line 80
    :cond_3
    :goto_2
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    .line 81
    .line 82
    .line 83
    move-result v0

    .line 84
    const v5, -0x9ba15c5

    .line 85
    .line 86
    .line 87
    if-eq v0, v5, :cond_9

    .line 88
    .line 89
    const v5, 0x56761c1

    .line 90
    .line 91
    .line 92
    if-eq v0, v5, :cond_7

    .line 93
    .line 94
    const v5, 0x567733b

    .line 95
    .line 96
    .line 97
    if-eq v0, v5, :cond_4

    .line 98
    .line 99
    goto :goto_4

    .line 100
    :cond_4
    const-string v0, "__fav"

    .line 101
    .line 102
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result v0

    .line 106
    if-nez v0, :cond_5

    .line 107
    .line 108
    goto :goto_4

    .line 109
    :cond_5
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->V:Ljava/util/List;

    .line 110
    .line 111
    new-instance v5, Ljava/util/ArrayList;

    .line 112
    .line 113
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 114
    .line 115
    .line 116
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 117
    .line 118
    .line 119
    move-result-object v0

    .line 120
    :cond_6
    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 121
    .line 122
    .line 123
    move-result v6

    .line 124
    if-eqz v6, :cond_f

    .line 125
    .line 126
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v6

    .line 130
    move-object v7, v6

    .line 131
    check-cast v7, LD1/n;

    .line 132
    .line 133
    iget-object v8, p0, Lcom/djchany/iptv/ui/LiveActivity;->b0:Ljava/util/Set;

    .line 134
    .line 135
    iget v7, v7, LD1/n;->a:I

    .line 136
    .line 137
    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v7

    .line 141
    invoke-interface {v8, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 142
    .line 143
    .line 144
    move-result v7

    .line 145
    if-eqz v7, :cond_6

    .line 146
    .line 147
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 148
    .line 149
    .line 150
    goto :goto_3

    .line 151
    :cond_7
    const-string v0, "__all"

    .line 152
    .line 153
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 154
    .line 155
    .line 156
    move-result v0

    .line 157
    if-nez v0, :cond_8

    .line 158
    .line 159
    goto :goto_4

    .line 160
    :cond_8
    iget-object v5, p0, Lcom/djchany/iptv/ui/LiveActivity;->V:Ljava/util/List;

    .line 161
    .line 162
    goto/16 :goto_8

    .line 163
    .line 164
    :cond_9
    const-string v0, "__recent"

    .line 165
    .line 166
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 167
    .line 168
    .line 169
    move-result v0

    .line 170
    if-nez v0, :cond_b

    .line 171
    .line 172
    :goto_4
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->V:Ljava/util/List;

    .line 173
    .line 174
    new-instance v5, Ljava/util/ArrayList;

    .line 175
    .line 176
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 177
    .line 178
    .line 179
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    :cond_a
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 184
    .line 185
    .line 186
    move-result v6

    .line 187
    if-eqz v6, :cond_f

    .line 188
    .line 189
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 190
    .line 191
    .line 192
    move-result-object v6

    .line 193
    move-object v7, v6

    .line 194
    check-cast v7, LD1/n;

    .line 195
    .line 196
    iget-object v7, v7, LD1/n;->e:Ljava/lang/String;

    .line 197
    .line 198
    invoke-static {v7, p1}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 199
    .line 200
    .line 201
    move-result v7

    .line 202
    if-eqz v7, :cond_a

    .line 203
    .line 204
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 205
    .line 206
    .line 207
    goto :goto_5

    .line 208
    :cond_b
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->V:Ljava/util/List;

    .line 209
    .line 210
    const/16 v5, 0xa

    .line 211
    .line 212
    invoke-static {v0, v5}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 213
    .line 214
    .line 215
    move-result v5

    .line 216
    invoke-static {v5}, LN1/u;->P(I)I

    .line 217
    .line 218
    .line 219
    move-result v5

    .line 220
    const/16 v6, 0x10

    .line 221
    .line 222
    if-ge v5, v6, :cond_c

    .line 223
    .line 224
    const/16 v5, 0x10

    .line 225
    .line 226
    :cond_c
    new-instance v6, Ljava/util/LinkedHashMap;

    .line 227
    .line 228
    invoke-direct {v6, v5}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 229
    .line 230
    .line 231
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 232
    .line 233
    .line 234
    move-result-object v0

    .line 235
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 236
    .line 237
    .line 238
    move-result v5

    .line 239
    if-eqz v5, :cond_d

    .line 240
    .line 241
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 242
    .line 243
    .line 244
    move-result-object v5

    .line 245
    move-object v7, v5

    .line 246
    check-cast v7, LD1/n;

    .line 247
    .line 248
    iget v7, v7, LD1/n;->a:I

    .line 249
    .line 250
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 251
    .line 252
    .line 253
    move-result-object v7

    .line 254
    invoke-interface {v6, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    .line 256
    .line 257
    goto :goto_6

    .line 258
    :cond_d
    invoke-static {}, Ly2/l;->R()Ljava/util/ArrayList;

    .line 259
    .line 260
    .line 261
    move-result-object v0

    .line 262
    new-instance v5, Ljava/util/ArrayList;

    .line 263
    .line 264
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 265
    .line 266
    .line 267
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 268
    .line 269
    .line 270
    move-result-object v0

    .line 271
    :cond_e
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 272
    .line 273
    .line 274
    move-result v7

    .line 275
    if-eqz v7, :cond_f

    .line 276
    .line 277
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 278
    .line 279
    .line 280
    move-result-object v7

    .line 281
    check-cast v7, Ljava/lang/Number;

    .line 282
    .line 283
    invoke-virtual {v7}, Ljava/lang/Number;->intValue()I

    .line 284
    .line 285
    .line 286
    move-result v7

    .line 287
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 288
    .line 289
    .line 290
    move-result-object v7

    .line 291
    invoke-virtual {v6, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 292
    .line 293
    .line 294
    move-result-object v7

    .line 295
    check-cast v7, LD1/n;

    .line 296
    .line 297
    if-eqz v7, :cond_e

    .line 298
    .line 299
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 300
    .line 301
    .line 302
    goto :goto_7

    .line 303
    :cond_f
    :goto_8
    iput-object v5, p0, Lcom/djchany/iptv/ui/LiveActivity;->Y:Ljava/util/List;

    .line 304
    .line 305
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->U:LE1/n0;

    .line 306
    .line 307
    if-eqz v0, :cond_19

    .line 308
    .line 309
    invoke-virtual {v0, v5}, LE1/n0;->f(Ljava/util/List;)V

    .line 310
    .line 311
    .line 312
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->N:Landroidx/recyclerview/widget/RecyclerView;

    .line 313
    .line 314
    if-eqz v0, :cond_18

    .line 315
    .line 316
    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->a0(I)V

    .line 317
    .line 318
    .line 319
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->W:Ljava/lang/Object;

    .line 320
    .line 321
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 322
    .line 323
    .line 324
    move-result-object v0

    .line 325
    :cond_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 326
    .line 327
    .line 328
    move-result v5

    .line 329
    if-eqz v5, :cond_11

    .line 330
    .line 331
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 332
    .line 333
    .line 334
    move-result-object v5

    .line 335
    move-object v6, v5

    .line 336
    check-cast v6, LE1/C;

    .line 337
    .line 338
    iget-object v6, v6, LE1/C;->a:Ljava/lang/String;

    .line 339
    .line 340
    invoke-virtual {v6, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 341
    .line 342
    .line 343
    move-result v6

    .line 344
    if-eqz v6, :cond_10

    .line 345
    .line 346
    goto :goto_9

    .line 347
    :cond_11
    move-object v5, v3

    .line 348
    :goto_9
    check-cast v5, LE1/C;

    .line 349
    .line 350
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->L:Landroid/widget/TextView;

    .line 351
    .line 352
    if-eqz v0, :cond_17

    .line 353
    .line 354
    if-eqz v5, :cond_12

    .line 355
    .line 356
    iget-object v5, v5, LE1/C;->b:Ljava/lang/String;

    .line 357
    .line 358
    goto :goto_a

    .line 359
    :cond_12
    const-string v5, ""

    .line 360
    .line 361
    :goto_a
    iget-object v6, p0, Lcom/djchany/iptv/ui/LiveActivity;->Y:Ljava/util/List;

    .line 362
    .line 363
    invoke-interface {v6}, Ljava/util/List;->size()I

    .line 364
    .line 365
    .line 366
    move-result v6

    .line 367
    new-instance v7, Ljava/lang/StringBuilder;

    .line 368
    .line 369
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 370
    .line 371
    .line 372
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 373
    .line 374
    .line 375
    const-string v5, "  \u00b7  "

    .line 376
    .line 377
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 378
    .line 379
    .line 380
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 381
    .line 382
    .line 383
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 384
    .line 385
    .line 386
    move-result-object v5

    .line 387
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 388
    .line 389
    .line 390
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->T:LE1/n0;

    .line 391
    .line 392
    const-string v5, "catAdapter"

    .line 393
    .line 394
    if-eqz v0, :cond_16

    .line 395
    .line 396
    invoke-virtual {v0, v2}, LE1/n0;->e(I)V

    .line 397
    .line 398
    .line 399
    iget-object v0, p0, Lcom/djchany/iptv/ui/LiveActivity;->T:LE1/n0;

    .line 400
    .line 401
    if-eqz v0, :cond_15

    .line 402
    .line 403
    iget-object v2, p0, Lcom/djchany/iptv/ui/LiveActivity;->W:Ljava/lang/Object;

    .line 404
    .line 405
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 406
    .line 407
    .line 408
    move-result-object v2

    .line 409
    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 410
    .line 411
    .line 412
    move-result v3

    .line 413
    if-eqz v3, :cond_14

    .line 414
    .line 415
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 416
    .line 417
    .line 418
    move-result-object v3

    .line 419
    check-cast v3, LE1/C;

    .line 420
    .line 421
    iget-object v3, v3, LE1/C;->a:Ljava/lang/String;

    .line 422
    .line 423
    invoke-virtual {v3, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 424
    .line 425
    .line 426
    move-result v3

    .line 427
    if-eqz v3, :cond_13

    .line 428
    .line 429
    move v4, v1

    .line 430
    goto :goto_c

    .line 431
    :cond_13
    add-int/lit8 v1, v1, 0x1

    .line 432
    .line 433
    goto :goto_b

    .line 434
    :cond_14
    :goto_c
    invoke-virtual {v0, v4}, LE1/n0;->e(I)V

    .line 435
    .line 436
    .line 437
    return-void

    .line 438
    :cond_15
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 439
    .line 440
    .line 441
    throw v3

    .line 442
    :cond_16
    invoke-static {v5}, LZ1/g;->h(Ljava/lang/String;)V

    .line 443
    .line 444
    .line 445
    throw v3

    .line 446
    :cond_17
    const-string p1, "tvCatTitle"

    .line 447
    .line 448
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 449
    .line 450
    .line 451
    throw v3

    .line 452
    :cond_18
    const-string p1, "rvChannels"

    .line 453
    .line 454
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 455
    .line 456
    .line 457
    throw v3

    .line 458
    :cond_19
    const-string p1, "chAdapter"

    .line 459
    .line 460
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 461
    .line 462
    .line 463
    throw v3
.end method
