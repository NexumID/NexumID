.class public Lh/M;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ln0/Z;
.implements Lj0/c;
.implements Lk0/k;
.implements Ln/G0;
.implements Lm/y;
.implements Lm/l;
.implements Ln/Z;
.implements Lp0/d;
.implements Lt0/A;
.implements Lv1/i;


# instance fields
.field public g:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 3

    sparse-switch p1, :sswitch_data_0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance p1, Lh0/d;

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/4 v2, 0x5

    .line 4
    invoke-direct {p1, v2, v0, v1}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    .line 5
    iput-object p1, p0, Lh/M;->g:Ljava/lang/Object;

    return-void

    .line 6
    :sswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lh/M;->g:Ljava/lang/Object;

    return-void

    .line 8
    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 9
    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lh/M;->g:Ljava/lang/Object;

    return-void

    .line 10
    :sswitch_2
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    .line 11
    const-string v0, "timeUnit"

    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 12
    new-instance v0, Lu2/n;

    .line 13
    sget-object v1, Lt2/d;->h:Lt2/d;

    .line 14
    invoke-direct {v0, v1, p1}, Lu2/n;-><init>(Lt2/d;Ljava/util/concurrent/TimeUnit;)V

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-object v0, p0, Lh/M;->g:Ljava/lang/Object;

    return-void

    .line 17
    :sswitch_3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance p1, LB2/a;

    const/16 v0, 0x10

    .line 19
    invoke-direct {p1, v0}, LB2/a;-><init>(I)V

    .line 20
    iput-object p1, p0, Lh/M;->g:Ljava/lang/Object;

    return-void

    .line 21
    :sswitch_4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance p1, Li0/a;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Li0/a;-><init>(I)V

    iput-object p1, p0, Lh/M;->g:Ljava/lang/Object;

    return-void

    .line 23
    :sswitch_5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lh/M;->g:Ljava/lang/Object;

    return-void

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_5
        0x6 -> :sswitch_4
        0xe -> :sswitch_3
        0x10 -> :sswitch_2
        0x11 -> :sswitch_1
        0x15 -> :sswitch_0
    .end sparse-switch
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lh/M;->g:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static s(Ls1/j;Lx1/i;Lv1/b;Lv1/c;)Lx1/p;
    .locals 9

    .line 1
    new-instance v8, Lx1/p;

    .line 2
    .line 3
    iget-object v0, p3, Lv1/c;->a:Landroid/graphics/Bitmap;

    .line 4
    .line 5
    iget-object v1, p1, Lx1/i;->a:Landroid/content/Context;

    .line 6
    .line 7
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    .line 12
    .line 13
    invoke-direct {v2, v1, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    .line 14
    .line 15
    .line 16
    sget-object v3, Lo1/f;->g:Lo1/f;

    .line 17
    .line 18
    const-string v0, "coil#disk_cache_key"

    .line 19
    .line 20
    iget-object p3, p3, Lv1/c;->b:Ljava/util/Map;

    .line 21
    .line 22
    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    instance-of v1, v0, Ljava/lang/String;

    .line 27
    .line 28
    const/4 v4, 0x0

    .line 29
    if-eqz v1, :cond_0

    .line 30
    .line 31
    check-cast v0, Ljava/lang/String;

    .line 32
    .line 33
    move-object v5, v0

    .line 34
    goto :goto_0

    .line 35
    :cond_0
    move-object v5, v4

    .line 36
    :goto_0
    const-string v0, "coil#is_sampled"

    .line 37
    .line 38
    invoke-interface {p3, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p3

    .line 42
    instance-of v0, p3, Ljava/lang/Boolean;

    .line 43
    .line 44
    if-eqz v0, :cond_1

    .line 45
    .line 46
    move-object v4, p3

    .line 47
    check-cast v4, Ljava/lang/Boolean;

    .line 48
    .line 49
    :cond_1
    const/4 p3, 0x0

    .line 50
    if-eqz v4, :cond_2

    .line 51
    .line 52
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    move v6, v0

    .line 57
    goto :goto_1

    .line 58
    :cond_2
    const/4 v6, 0x0

    .line 59
    :goto_1
    sget-object v0, LB1/f;->a:Landroid/graphics/Bitmap$Config;

    .line 60
    .line 61
    instance-of v0, p0, Ls1/j;

    .line 62
    .line 63
    if-eqz v0, :cond_3

    .line 64
    .line 65
    iget-boolean p0, p0, Ls1/j;->g:Z

    .line 66
    .line 67
    if-eqz p0, :cond_3

    .line 68
    .line 69
    const/4 p0, 0x1

    .line 70
    const/4 v7, 0x1

    .line 71
    goto :goto_2

    .line 72
    :cond_3
    const/4 v7, 0x0

    .line 73
    :goto_2
    move-object v0, v8

    .line 74
    move-object v1, v2

    .line 75
    move-object v2, p1

    .line 76
    move-object v4, p2

    .line 77
    invoke-direct/range {v0 .. v7}, Lx1/p;-><init>(Landroid/graphics/drawable/Drawable;Lx1/i;Lo1/f;Lv1/b;Ljava/lang/String;ZZ)V

    .line 78
    .line 79
    .line 80
    return-object v8
.end method


# virtual methods
.method public E(Le0/d;)Lk0/l;
    .locals 3

    .line 1
    sget v0, LY/x;->a:I

    .line 2
    .line 3
    const/16 v1, 0x17

    .line 4
    .line 5
    if-lt v0, v1, :cond_1

    .line 6
    .line 7
    const/16 v1, 0x1f

    .line 8
    .line 9
    if-lt v0, v1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    iget-object v1, p0, Lh/M;->g:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v1, Lh/l;

    .line 15
    .line 16
    const/16 v2, 0x1c

    .line 17
    .line 18
    if-lt v0, v2, :cond_1

    .line 19
    .line 20
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    const-string v1, "com.amazon.hardware.tv_screen"

    .line 25
    .line 26
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-eqz v0, :cond_1

    .line 31
    .line 32
    :goto_0
    iget-object v0, p1, Le0/d;->d:Ljava/lang/Object;

    .line 33
    .line 34
    check-cast v0, LV/o;

    .line 35
    .line 36
    iget-object v0, v0, LV/o;->n:Ljava/lang/String;

    .line 37
    .line 38
    invoke-static {v0}, LV/F;->g(Ljava/lang/String;)I

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    new-instance v1, Ljava/lang/StringBuilder;

    .line 43
    .line 44
    const-string v2, "Creating an asynchronous MediaCodec adapter for track type "

    .line 45
    .line 46
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    invoke-static {v0}, LY/x;->C(I)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v1

    .line 60
    const-string v2, "DMCodecAdapterFactory"

    .line 61
    .line 62
    invoke-static {v2, v1}, LY/l;->r(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    new-instance v1, LB/c;

    .line 66
    .line 67
    invoke-direct {v1, v0}, LB/c;-><init>(I)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v1, p1}, LB/c;->H(Le0/d;)Lk0/d;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    return-object p1

    .line 75
    :cond_1
    new-instance v0, Lf1/d;

    .line 76
    .line 77
    const/16 v1, 0x8

    .line 78
    .line 79
    invoke-direct {v0, v1}, Lf1/d;-><init>(I)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v0, p1}, Lf1/d;->E(Le0/d;)Lk0/l;

    .line 83
    .line 84
    .line 85
    move-result-object p1

    .line 86
    return-object p1
.end method

.method public a(Lm/n;Landroid/view/MenuItem;)Z
    .locals 0

    .line 1
    iget-object p1, p0, Lh/M;->g:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Landroidx/appcompat/widget/ActionMenuView;

    .line 4
    .line 5
    iget-object p1, p1, Landroidx/appcompat/widget/ActionMenuView;->F:Ln/n;

    .line 6
    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    check-cast p1, Ln/X0;

    .line 10
    .line 11
    iget-object p1, p1, Ln/X0;->g:Landroidx/appcompat/widget/Toolbar;

    .line 12
    .line 13
    iget-object p1, p1, Landroidx/appcompat/widget/Toolbar;->M:LE/o;

    .line 14
    .line 15
    invoke-virtual {p1}, LE/o;->I()V

    .line 16
    .line 17
    .line 18
    :cond_0
    const/4 p1, 0x0

    .line 19
    return p1
.end method

.method public b(Lv1/b;)Lv1/c;
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    return-object p1
.end method

.method public c(Lm/n;Z)V
    .locals 2

    .line 1
    instance-of v0, p1, Lm/F;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lm/F;

    .line 7
    .line 8
    iget-object v0, v0, Lm/F;->z:Lm/n;

    .line 9
    .line 10
    invoke-virtual {v0}, Lm/n;->k()Lm/n;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const/4 v1, 0x0

    .line 15
    invoke-virtual {v0, v1}, Lm/n;->c(Z)V

    .line 16
    .line 17
    .line 18
    :cond_0
    iget-object v0, p0, Lh/M;->g:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v0, Ln/k;

    .line 21
    .line 22
    iget-object v0, v0, Ln/k;->k:Lm/y;

    .line 23
    .line 24
    if-eqz v0, :cond_1

    .line 25
    .line 26
    invoke-interface {v0, p1, p2}, Lm/y;->c(Lm/n;Z)V

    .line 27
    .line 28
    .line 29
    :cond_1
    return-void
.end method

.method public e(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public f(Lv1/b;Landroid/graphics/Bitmap;Ljava/util/Map;)V
    .locals 2

    .line 1
    invoke-static {p2}, Landroid/support/v4/media/session/b;->z(Landroid/graphics/Bitmap;)I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iget-object v1, p0, Lh/M;->g:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lv1/j;

    .line 8
    .line 9
    invoke-interface {v1, p1, p2, p3, v0}, Lv1/j;->G(Lv1/b;Landroid/graphics/Bitmap;Ljava/util/Map;I)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public g(Lm/n;Lm/p;)V
    .locals 7

    .line 1
    iget-object v0, p0, Lh/M;->g:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lm/h;

    .line 4
    .line 5
    iget-object v1, v0, Lm/h;->l:Landroid/os/Handler;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    iget-object v1, v0, Lm/h;->n:Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 14
    .line 15
    .line 16
    move-result v3

    .line 17
    const/4 v4, 0x0

    .line 18
    :goto_0
    const/4 v5, -0x1

    .line 19
    if-ge v4, v3, :cond_1

    .line 20
    .line 21
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v6

    .line 25
    check-cast v6, Lm/g;

    .line 26
    .line 27
    iget-object v6, v6, Lm/g;->b:Lm/n;

    .line 28
    .line 29
    if-ne p1, v6, :cond_0

    .line 30
    .line 31
    goto :goto_1

    .line 32
    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    const/4 v4, -0x1

    .line 36
    :goto_1
    if-ne v4, v5, :cond_2

    .line 37
    .line 38
    return-void

    .line 39
    :cond_2
    add-int/lit8 v4, v4, 0x1

    .line 40
    .line 41
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    if-ge v4, v3, :cond_3

    .line 46
    .line 47
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    move-object v2, v1

    .line 52
    check-cast v2, Lm/g;

    .line 53
    .line 54
    :cond_3
    new-instance v1, Lm/f;

    .line 55
    .line 56
    invoke-direct {v1, p0, v2, p2, p1}, Lm/f;-><init>(Lh/M;Lm/g;Lm/p;Lm/n;)V

    .line 57
    .line 58
    .line 59
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 60
    .line 61
    .line 62
    move-result-wide v2

    .line 63
    const-wide/16 v4, 0xc8

    .line 64
    .line 65
    add-long/2addr v2, v4

    .line 66
    iget-object p2, v0, Lm/h;->l:Landroid/os/Handler;

    .line 67
    .line 68
    invoke-virtual {p2, v1, p1, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    .line 69
    .line 70
    .line 71
    return-void
.end method

.method public h(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public i(I)V
    .locals 0

    .line 1
    return-void
.end method

.method public j(IF)V
    .locals 0

    .line 1
    return-void
.end method

.method public k(Lm/n;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lh/M;->g:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroidx/appcompat/widget/ActionMenuView;

    .line 4
    .line 5
    iget-object v0, v0, Landroidx/appcompat/widget/ActionMenuView;->A:Ln/X0;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {v0, p1}, Ln/X0;->k(Lm/n;)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method

.method public l(Lm/n;)Z
    .locals 3

    .line 1
    iget-object v0, p0, Lh/M;->g:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ln/k;

    .line 4
    .line 5
    iget-object v1, v0, Ln/k;->i:Lm/n;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    if-ne p1, v1, :cond_0

    .line 9
    .line 10
    return v2

    .line 11
    :cond_0
    move-object v1, p1

    .line 12
    check-cast v1, Lm/F;

    .line 13
    .line 14
    iget-object v1, v1, Lm/F;->A:Lm/p;

    .line 15
    .line 16
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    iget-object v0, v0, Ln/k;->k:Lm/y;

    .line 23
    .line 24
    if-eqz v0, :cond_1

    .line 25
    .line 26
    invoke-interface {v0, p1}, Lm/y;->l(Lm/n;)Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    :cond_1
    return v2
.end method

.method public m(Lm/n;Lm/p;)V
    .locals 0

    .line 1
    iget-object p2, p0, Lh/M;->g:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p2, Lm/h;

    .line 4
    .line 5
    iget-object p2, p2, Lm/h;->l:Landroid/os/Handler;

    .line 6
    .line 7
    invoke-virtual {p2, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public n()Lp1/i;
    .locals 3

    .line 1
    iget-object v0, p0, Lh/M;->g:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lp1/b;

    .line 4
    .line 5
    iget-object v1, v0, Lp1/b;->d:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lp1/g;

    .line 8
    .line 9
    monitor-enter v1

    .line 10
    const/4 v2, 0x1

    .line 11
    :try_start_0
    invoke-virtual {v0, v2}, Lp1/b;->b(Z)V

    .line 12
    .line 13
    .line 14
    iget-object v0, v0, Lp1/b;->b:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v0, Lp1/c;

    .line 17
    .line 18
    iget-object v0, v0, Lp1/c;->a:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {v1, v0}, Lp1/g;->d(Ljava/lang/String;)Lp1/d;

    .line 21
    .line 22
    .line 23
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    monitor-exit v1

    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    new-instance v1, Lp1/i;

    .line 28
    .line 29
    invoke-direct {v1, v0}, Lp1/i;-><init>(Lp1/d;)V

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    const/4 v1, 0x0

    .line 34
    :goto_0
    return-object v1

    .line 35
    :catchall_0
    move-exception v0

    .line 36
    monitor-exit v1

    .line 37
    throw v0
.end method

.method public o(Ln0/a0;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lh/M;->g:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Lh0/k;

    .line 4
    .line 5
    iget-object v0, p1, Lh0/k;->w:Ln0/x;

    .line 6
    .line 7
    invoke-interface {v0, p1}, Ln0/Z;->o(Ln0/a0;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public declared-synchronized p(Lq2/x;)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    const-string v0, "route"

    .line 3
    .line 4
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lh/M;->g:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v0, Ljava/util/LinkedHashSet;

    .line 10
    .line 11
    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    .line 13
    .line 14
    monitor-exit p0

    .line 15
    return-void

    .line 16
    :catchall_0
    move-exception p1

    .line 17
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 18
    throw p1
.end method

.method public q(Lx1/i;Lv1/b;Ly1/h;Ly1/g;)Lv1/c;
    .locals 17

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    iget-object v3, v0, Lx1/i;->n:Lx1/b;

    .line 8
    .line 9
    iget-boolean v3, v3, Lx1/b;->g:Z

    .line 10
    .line 11
    const/4 v4, 0x0

    .line 12
    if-nez v3, :cond_0

    .line 13
    .line 14
    return-object v4

    .line 15
    :cond_0
    move-object/from16 v3, p0

    .line 16
    .line 17
    iget-object v5, v3, Lh/M;->g:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v5, Ln1/j;

    .line 20
    .line 21
    iget-object v5, v5, Ln1/j;->c:LM1/h;

    .line 22
    .line 23
    invoke-virtual {v5}, LM1/h;->getValue()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v5

    .line 27
    check-cast v5, Lv1/d;

    .line 28
    .line 29
    if-eqz v5, :cond_1

    .line 30
    .line 31
    iget-object v6, v5, Lv1/d;->a:Lv1/i;

    .line 32
    .line 33
    invoke-interface {v6, v1}, Lv1/i;->b(Lv1/b;)Lv1/c;

    .line 34
    .line 35
    .line 36
    move-result-object v6

    .line 37
    if-nez v6, :cond_2

    .line 38
    .line 39
    iget-object v5, v5, Lv1/d;->b:Lv1/j;

    .line 40
    .line 41
    invoke-interface {v5, v1}, Lv1/j;->b(Lv1/b;)Lv1/c;

    .line 42
    .line 43
    .line 44
    move-result-object v6

    .line 45
    goto :goto_0

    .line 46
    :cond_1
    move-object v6, v4

    .line 47
    :cond_2
    :goto_0
    if-eqz v6, :cond_14

    .line 48
    .line 49
    iget-object v5, v6, Lv1/c;->a:Landroid/graphics/Bitmap;

    .line 50
    .line 51
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    .line 52
    .line 53
    .line 54
    move-result-object v7

    .line 55
    if-nez v7, :cond_3

    .line 56
    .line 57
    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 58
    .line 59
    :cond_3
    invoke-static {v0, v7}, LE/o;->D(Lx1/i;Landroid/graphics/Bitmap$Config;)Z

    .line 60
    .line 61
    .line 62
    move-result v7

    .line 63
    if-nez v7, :cond_4

    .line 64
    .line 65
    :goto_1
    const/4 v8, 0x0

    .line 66
    goto/16 :goto_a

    .line 67
    .line 68
    :cond_4
    const-string v7, "coil#is_sampled"

    .line 69
    .line 70
    iget-object v9, v6, Lv1/c;->b:Ljava/util/Map;

    .line 71
    .line 72
    invoke-interface {v9, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v7

    .line 76
    instance-of v9, v7, Ljava/lang/Boolean;

    .line 77
    .line 78
    if-eqz v9, :cond_5

    .line 79
    .line 80
    check-cast v7, Ljava/lang/Boolean;

    .line 81
    .line 82
    goto :goto_2

    .line 83
    :cond_5
    move-object v7, v4

    .line 84
    :goto_2
    if-eqz v7, :cond_6

    .line 85
    .line 86
    invoke-virtual {v7}, Ljava/lang/Boolean;->booleanValue()Z

    .line 87
    .line 88
    .line 89
    move-result v7

    .line 90
    goto :goto_3

    .line 91
    :cond_6
    const/4 v7, 0x0

    .line 92
    :goto_3
    sget-object v9, Ly1/h;->c:Ly1/h;

    .line 93
    .line 94
    invoke-static {v2, v9}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v9

    .line 98
    const/4 v10, 0x1

    .line 99
    if-eqz v9, :cond_8

    .line 100
    .line 101
    if-eqz v7, :cond_7

    .line 102
    .line 103
    goto :goto_1

    .line 104
    :cond_7
    :goto_4
    const/4 v8, 0x1

    .line 105
    goto/16 :goto_a

    .line 106
    .line 107
    :cond_8
    const-string v9, "coil#transformation_size"

    .line 108
    .line 109
    iget-object v1, v1, Lv1/b;->h:Ljava/util/Map;

    .line 110
    .line 111
    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object v1

    .line 115
    check-cast v1, Ljava/lang/String;

    .line 116
    .line 117
    if-eqz v1, :cond_9

    .line 118
    .line 119
    invoke-virtual/range {p3 .. p3}, Ly1/h;->toString()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v8

    .line 127
    goto/16 :goto_a

    .line 128
    .line 129
    :cond_9
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    .line 130
    .line 131
    .line 132
    move-result v1

    .line 133
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    .line 134
    .line 135
    .line 136
    move-result v5

    .line 137
    iget-object v9, v2, Ly1/h;->a:Lk0/p;

    .line 138
    .line 139
    instance-of v11, v9, Ly1/a;

    .line 140
    .line 141
    const v12, 0x7fffffff

    .line 142
    .line 143
    .line 144
    if-eqz v11, :cond_a

    .line 145
    .line 146
    check-cast v9, Ly1/a;

    .line 147
    .line 148
    iget v9, v9, Ly1/a;->a:I

    .line 149
    .line 150
    goto :goto_5

    .line 151
    :cond_a
    const v9, 0x7fffffff

    .line 152
    .line 153
    .line 154
    :goto_5
    iget-object v2, v2, Ly1/h;->b:Lk0/p;

    .line 155
    .line 156
    instance-of v11, v2, Ly1/a;

    .line 157
    .line 158
    if-eqz v11, :cond_b

    .line 159
    .line 160
    check-cast v2, Ly1/a;

    .line 161
    .line 162
    iget v2, v2, Ly1/a;->a:I

    .line 163
    .line 164
    move-object/from16 v11, p4

    .line 165
    .line 166
    goto :goto_6

    .line 167
    :cond_b
    move-object/from16 v11, p4

    .line 168
    .line 169
    const v2, 0x7fffffff

    .line 170
    .line 171
    .line 172
    :goto_6
    invoke-static {v1, v5, v9, v2, v11}, Li/a;->f(IIIILy1/g;)D

    .line 173
    .line 174
    .line 175
    move-result-wide v13

    .line 176
    invoke-static/range {p1 .. p1}, LB1/d;->a(Lx1/i;)Z

    .line 177
    .line 178
    .line 179
    move-result v0

    .line 180
    const-wide/high16 v15, 0x3ff0000000000000L    # 1.0

    .line 181
    .line 182
    if-eqz v0, :cond_d

    .line 183
    .line 184
    cmpl-double v11, v13, v15

    .line 185
    .line 186
    if-lez v11, :cond_c

    .line 187
    .line 188
    move-wide v11, v15

    .line 189
    goto :goto_7

    .line 190
    :cond_c
    move-wide v11, v13

    .line 191
    :goto_7
    int-to-double v8, v9

    .line 192
    move/from16 p2, v5

    .line 193
    .line 194
    int-to-double v4, v1

    .line 195
    mul-double v4, v4, v11

    .line 196
    .line 197
    sub-double/2addr v8, v4

    .line 198
    invoke-static {v8, v9}, Ljava/lang/Math;->abs(D)D

    .line 199
    .line 200
    .line 201
    move-result-wide v4

    .line 202
    cmpg-double v1, v4, v15

    .line 203
    .line 204
    if-lez v1, :cond_7

    .line 205
    .line 206
    int-to-double v1, v2

    .line 207
    move/from16 v4, p2

    .line 208
    .line 209
    int-to-double v4, v4

    .line 210
    mul-double v11, v11, v4

    .line 211
    .line 212
    sub-double/2addr v1, v11

    .line 213
    invoke-static {v1, v2}, Ljava/lang/Math;->abs(D)D

    .line 214
    .line 215
    .line 216
    move-result-wide v1

    .line 217
    cmpg-double v4, v1, v15

    .line 218
    .line 219
    if-gtz v4, :cond_11

    .line 220
    .line 221
    goto :goto_4

    .line 222
    :cond_d
    move v4, v5

    .line 223
    const/high16 v5, -0x80000000

    .line 224
    .line 225
    if-eq v9, v5, :cond_f

    .line 226
    .line 227
    if-ne v9, v12, :cond_e

    .line 228
    .line 229
    goto :goto_8

    .line 230
    :cond_e
    sub-int/2addr v9, v1

    .line 231
    invoke-static {v9}, Ljava/lang/Math;->abs(I)I

    .line 232
    .line 233
    .line 234
    move-result v1

    .line 235
    if-gt v1, v10, :cond_11

    .line 236
    .line 237
    :cond_f
    :goto_8
    if-eq v2, v5, :cond_7

    .line 238
    .line 239
    if-ne v2, v12, :cond_10

    .line 240
    .line 241
    goto/16 :goto_4

    .line 242
    .line 243
    :cond_10
    sub-int/2addr v2, v4

    .line 244
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    .line 245
    .line 246
    .line 247
    move-result v1

    .line 248
    if-gt v1, v10, :cond_11

    .line 249
    .line 250
    goto/16 :goto_4

    .line 251
    .line 252
    :cond_11
    cmpg-double v1, v13, v15

    .line 253
    .line 254
    if-nez v1, :cond_12

    .line 255
    .line 256
    goto :goto_9

    .line 257
    :cond_12
    if-nez v0, :cond_13

    .line 258
    .line 259
    goto/16 :goto_1

    .line 260
    .line 261
    :cond_13
    :goto_9
    cmpl-double v0, v13, v15

    .line 262
    .line 263
    if-lez v0, :cond_7

    .line 264
    .line 265
    if-eqz v7, :cond_7

    .line 266
    .line 267
    goto/16 :goto_1

    .line 268
    .line 269
    :goto_a
    if-eqz v8, :cond_14

    .line 270
    .line 271
    move-object v4, v6

    .line 272
    goto :goto_b

    .line 273
    :cond_14
    const/4 v4, 0x0

    .line 274
    :goto_b
    return-object v4
.end method

.method public r(Lx1/i;Ljava/lang/Object;Lx1/m;Ln1/c;)Lv1/b;
    .locals 6

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object p4, p0, Lh/M;->g:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast p4, Ln1/j;

    .line 7
    .line 8
    iget-object p4, p4, Ln1/j;->g:Ln1/b;

    .line 9
    .line 10
    iget-object p4, p4, Ln1/b;->c:Ljava/util/List;

    .line 11
    .line 12
    invoke-interface {p4}, Ljava/util/Collection;->size()I

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    const/4 v1, 0x0

    .line 17
    :goto_0
    const/4 v2, 0x0

    .line 18
    if-ge v1, v0, :cond_1

    .line 19
    .line 20
    invoke-interface {p4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    check-cast v3, LM1/e;

    .line 25
    .line 26
    iget-object v4, v3, LM1/e;->g:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v4, Lt1/b;

    .line 29
    .line 30
    iget-object v3, v3, LM1/e;->h:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v3, Ljava/lang/Class;

    .line 33
    .line 34
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    move-result-object v5

    .line 38
    invoke-virtual {v3, v5}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    if-eqz v3, :cond_0

    .line 43
    .line 44
    const-string v3, "null cannot be cast to non-null type coil.key.Keyer<kotlin.Any>"

    .line 45
    .line 46
    invoke-static {v4, v3}, LZ1/g;->c(Ljava/lang/Object;Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    invoke-interface {v4, p2, p3}, Lt1/b;->a(Ljava/lang/Object;Lx1/m;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v3

    .line 53
    if-eqz v3, :cond_0

    .line 54
    .line 55
    goto :goto_1

    .line 56
    :cond_0
    add-int/lit8 v1, v1, 0x1

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_1
    move-object v3, v2

    .line 60
    :goto_1
    if-nez v3, :cond_2

    .line 61
    .line 62
    return-object v2

    .line 63
    :cond_2
    iget-object p2, p1, Lx1/i;->x:Lx1/n;

    .line 64
    .line 65
    iget-object p2, p2, Lx1/n;->g:Ljava/util/Map;

    .line 66
    .line 67
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    .line 68
    .line 69
    .line 70
    move-result p3

    .line 71
    sget-object p4, LN1/s;->g:LN1/s;

    .line 72
    .line 73
    if-eqz p3, :cond_3

    .line 74
    .line 75
    move-object p3, p4

    .line 76
    goto :goto_2

    .line 77
    :cond_3
    new-instance p3, Ljava/util/LinkedHashMap;

    .line 78
    .line 79
    invoke-direct {p3}, Ljava/util/LinkedHashMap;-><init>()V

    .line 80
    .line 81
    .line 82
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 83
    .line 84
    .line 85
    move-result-object p2

    .line 86
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 87
    .line 88
    .line 89
    move-result-object p2

    .line 90
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 91
    .line 92
    .line 93
    move-result v0

    .line 94
    if-nez v0, :cond_5

    .line 95
    .line 96
    :goto_2
    iget-object p1, p1, Lx1/i;->f:LN1/r;

    .line 97
    .line 98
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 99
    .line 100
    .line 101
    invoke-interface {p3}, Ljava/util/Map;->isEmpty()Z

    .line 102
    .line 103
    .line 104
    move-result p1

    .line 105
    if-eqz p1, :cond_4

    .line 106
    .line 107
    new-instance p1, Lv1/b;

    .line 108
    .line 109
    invoke-direct {p1, v3, p4}, Lv1/b;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 110
    .line 111
    .line 112
    return-object p1

    .line 113
    :cond_4
    invoke-static {p3}, LN1/u;->S(Ljava/util/Map;)Ljava/util/LinkedHashMap;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    new-instance p2, Lv1/b;

    .line 118
    .line 119
    invoke-direct {p2, v3, p1}, Lv1/b;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 120
    .line 121
    .line 122
    return-object p2

    .line 123
    :cond_5
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    move-result-object p1

    .line 127
    check-cast p1, Ljava/util/Map$Entry;

    .line 128
    .line 129
    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object p1

    .line 133
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 134
    .line 135
    .line 136
    new-instance p1, Ljava/lang/ClassCastException;

    .line 137
    .line 138
    invoke-direct {p1}, Ljava/lang/ClassCastException;-><init>()V

    .line 139
    .line 140
    .line 141
    throw p1
.end method

.method public t()V
    .locals 12

    .line 1
    iget-object v0, p0, Lh/M;->g:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lh0/k;

    .line 4
    .line 5
    iget v1, v0, Lh0/k;->x:I

    .line 6
    .line 7
    add-int/lit8 v1, v1, -0x1

    .line 8
    .line 9
    iput v1, v0, Lh0/k;->x:I

    .line 10
    .line 11
    if-lez v1, :cond_0

    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    iget-object v1, v0, Lh0/k;->z:[Lh0/q;

    .line 15
    .line 16
    array-length v2, v1

    .line 17
    const/4 v3, 0x0

    .line 18
    const/4 v4, 0x0

    .line 19
    const/4 v5, 0x0

    .line 20
    :goto_0
    if-ge v4, v2, :cond_1

    .line 21
    .line 22
    aget-object v6, v1, v4

    .line 23
    .line 24
    invoke-virtual {v6}, Lh0/q;->u()V

    .line 25
    .line 26
    .line 27
    iget-object v6, v6, Lh0/q;->O:Ln0/f0;

    .line 28
    .line 29
    iget v6, v6, Ln0/f0;->a:I

    .line 30
    .line 31
    add-int/2addr v5, v6

    .line 32
    add-int/lit8 v4, v4, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    new-array v1, v5, [LV/U;

    .line 36
    .line 37
    iget-object v2, v0, Lh0/k;->z:[Lh0/q;

    .line 38
    .line 39
    array-length v4, v2

    .line 40
    const/4 v5, 0x0

    .line 41
    const/4 v6, 0x0

    .line 42
    :goto_1
    if-ge v5, v4, :cond_3

    .line 43
    .line 44
    aget-object v7, v2, v5

    .line 45
    .line 46
    invoke-virtual {v7}, Lh0/q;->u()V

    .line 47
    .line 48
    .line 49
    iget-object v8, v7, Lh0/q;->O:Ln0/f0;

    .line 50
    .line 51
    iget v8, v8, Ln0/f0;->a:I

    .line 52
    .line 53
    const/4 v9, 0x0

    .line 54
    :goto_2
    if-ge v9, v8, :cond_2

    .line 55
    .line 56
    add-int/lit8 v10, v6, 0x1

    .line 57
    .line 58
    invoke-virtual {v7}, Lh0/q;->u()V

    .line 59
    .line 60
    .line 61
    iget-object v11, v7, Lh0/q;->O:Ln0/f0;

    .line 62
    .line 63
    invoke-virtual {v11, v9}, Ln0/f0;->a(I)LV/U;

    .line 64
    .line 65
    .line 66
    move-result-object v11

    .line 67
    aput-object v11, v1, v6

    .line 68
    .line 69
    add-int/lit8 v9, v9, 0x1

    .line 70
    .line 71
    move v6, v10

    .line 72
    goto :goto_2

    .line 73
    :cond_2
    add-int/lit8 v5, v5, 0x1

    .line 74
    .line 75
    goto :goto_1

    .line 76
    :cond_3
    new-instance v2, Ln0/f0;

    .line 77
    .line 78
    invoke-direct {v2, v1}, Ln0/f0;-><init>([LV/U;)V

    .line 79
    .line 80
    .line 81
    iput-object v2, v0, Lh0/k;->y:Ln0/f0;

    .line 82
    .line 83
    iget-object v1, v0, Lh0/k;->w:Ln0/x;

    .line 84
    .line 85
    invoke-interface {v1, v0}, Ln0/x;->d(Ln0/y;)V

    .line 86
    .line 87
    .line 88
    return-void
.end method

.method public u()V
    .locals 7

    .line 1
    iget-object v0, p0, Lh/M;->g:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lt0/g;

    .line 4
    .line 5
    iget-object v1, v0, Lt0/g;->W0:Landroid/view/Surface;

    .line 6
    .line 7
    if-eqz v1, :cond_1

    .line 8
    .line 9
    iget-object v2, v0, Lt0/g;->L0:Lf0/i;

    .line 10
    .line 11
    iget-object v3, v2, Lf0/i;->b:Landroid/os/Handler;

    .line 12
    .line 13
    if-eqz v3, :cond_0

    .line 14
    .line 15
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 16
    .line 17
    .line 18
    move-result-wide v4

    .line 19
    new-instance v6, Lt0/z;

    .line 20
    .line 21
    invoke-direct {v6, v2, v1, v4, v5}, Lt0/z;-><init>(Lf0/i;Ljava/lang/Object;J)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v3, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 25
    .line 26
    .line 27
    :cond_0
    const/4 v1, 0x1

    .line 28
    iput-boolean v1, v0, Lt0/g;->Z0:Z

    .line 29
    .line 30
    :cond_1
    return-void
.end method

.method public v(LV/o;)I
    .locals 6

    .line 1
    const/4 v0, 0x4

    .line 2
    const/4 v1, 0x1

    .line 3
    iget-object v2, p1, LV/o;->n:Ljava/lang/String;

    .line 4
    .line 5
    const/4 v3, 0x0

    .line 6
    if-eqz v2, :cond_9

    .line 7
    .line 8
    invoke-static {v2}, LV/F;->i(Ljava/lang/String;)Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-nez v2, :cond_0

    .line 13
    .line 14
    goto/16 :goto_4

    .line 15
    .line 16
    :cond_0
    sget v2, LY/x;->a:I

    .line 17
    .line 18
    iget-object p1, p1, LV/o;->n:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    sget v2, LY/x;->a:I

    .line 24
    .line 25
    const/4 v4, -0x1

    .line 26
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    .line 27
    .line 28
    .line 29
    move-result v5

    .line 30
    sparse-switch v5, :sswitch_data_0

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :sswitch_0
    const-string v5, "image/png"

    .line 35
    .line 36
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result p1

    .line 40
    if-nez p1, :cond_1

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_1
    const/4 v4, 0x6

    .line 44
    goto :goto_0

    .line 45
    :sswitch_1
    const-string v5, "image/bmp"

    .line 46
    .line 47
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result p1

    .line 51
    if-nez p1, :cond_2

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_2
    const/4 v4, 0x5

    .line 55
    goto :goto_0

    .line 56
    :sswitch_2
    const-string v5, "image/webp"

    .line 57
    .line 58
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result p1

    .line 62
    if-nez p1, :cond_3

    .line 63
    .line 64
    goto :goto_0

    .line 65
    :cond_3
    const/4 v4, 0x4

    .line 66
    goto :goto_0

    .line 67
    :sswitch_3
    const-string v5, "image/jpeg"

    .line 68
    .line 69
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result p1

    .line 73
    if-nez p1, :cond_4

    .line 74
    .line 75
    goto :goto_0

    .line 76
    :cond_4
    const/4 v4, 0x3

    .line 77
    goto :goto_0

    .line 78
    :sswitch_4
    const-string v5, "image/heif"

    .line 79
    .line 80
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    move-result p1

    .line 84
    if-nez p1, :cond_5

    .line 85
    .line 86
    goto :goto_0

    .line 87
    :cond_5
    const/4 v4, 0x2

    .line 88
    goto :goto_0

    .line 89
    :sswitch_5
    const-string v5, "image/heic"

    .line 90
    .line 91
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 92
    .line 93
    .line 94
    move-result p1

    .line 95
    if-nez p1, :cond_6

    .line 96
    .line 97
    goto :goto_0

    .line 98
    :cond_6
    const/4 v4, 0x1

    .line 99
    goto :goto_0

    .line 100
    :sswitch_6
    const-string v5, "image/avif"

    .line 101
    .line 102
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result p1

    .line 106
    if-nez p1, :cond_7

    .line 107
    .line 108
    goto :goto_0

    .line 109
    :cond_7
    const/4 v4, 0x0

    .line 110
    :goto_0
    packed-switch v4, :pswitch_data_0

    .line 111
    .line 112
    .line 113
    goto :goto_2

    .line 114
    :pswitch_0
    const/16 p1, 0x1a

    .line 115
    .line 116
    if-lt v2, p1, :cond_8

    .line 117
    .line 118
    goto :goto_1

    .line 119
    :pswitch_1
    const/16 p1, 0x22

    .line 120
    .line 121
    if-lt v2, p1, :cond_8

    .line 122
    .line 123
    :goto_1
    :pswitch_2
    invoke-static {v0, v3, v3, v3}, LE/h;->e(IIII)I

    .line 124
    .line 125
    .line 126
    move-result p1

    .line 127
    goto :goto_3

    .line 128
    :cond_8
    :goto_2
    invoke-static {v1, v3, v3, v3}, LE/h;->e(IIII)I

    .line 129
    .line 130
    .line 131
    move-result p1

    .line 132
    :goto_3
    return p1

    .line 133
    :cond_9
    :goto_4
    invoke-static {v3, v3, v3, v3}, LE/h;->e(IIII)I

    .line 134
    .line 135
    .line 136
    move-result p1

    .line 137
    return p1

    .line 138
    nop

    .line 139
    :sswitch_data_0
    .sparse-switch
        -0x58abd7ba -> :sswitch_6
        -0x58a8e8f5 -> :sswitch_5
        -0x58a8e8f2 -> :sswitch_4
        -0x58a7d764 -> :sswitch_3
        -0x58a21830 -> :sswitch_2
        -0x3468a12f -> :sswitch_1
        -0x34686c8b -> :sswitch_0
    .end sparse-switch

    .line 140
    .line 141
    .line 142
    .line 143
    .line 144
    .line 145
    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    .line 151
    .line 152
    .line 153
    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    .line 161
    .line 162
    .line 163
    .line 164
    .line 165
    .line 166
    .line 167
    .line 168
    .line 169
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method public x()V
    .locals 3

    .line 1
    iget-object v0, p0, Lh/M;->g:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lt0/g;

    .line 4
    .line 5
    iget-object v1, v0, Lt0/g;->W0:Landroid/view/Surface;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    const/4 v2, 0x1

    .line 11
    invoke-virtual {v0, v1, v2}, Lt0/g;->F0(II)V

    .line 12
    .line 13
    .line 14
    :cond_0
    return-void
.end method
