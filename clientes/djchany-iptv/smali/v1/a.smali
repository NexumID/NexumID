.class public final Lv1/a;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public b:D

.field public final c:Z

.field public final d:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lv1/a;->a:Landroid/content/Context;

    .line 5
    .line 6
    sget-object v0, LB1/f;->a:Landroid/graphics/Bitmap$Config;

    .line 7
    .line 8
    const-wide v0, 0x3fc999999999999aL    # 0.2

    .line 9
    .line 10
    .line 11
    .line 12
    .line 13
    :try_start_0
    const-class v2, Landroid/app/ActivityManager;

    .line 14
    .line 15
    invoke-static {p1, v2}, Lj/e;->l(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    invoke-static {p1}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    check-cast p1, Landroid/app/ActivityManager;

    .line 23
    .line 24
    invoke-virtual {p1}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    .line 25
    .line 26
    .line 27
    move-result p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    if-eqz p1, :cond_0

    .line 29
    .line 30
    const-wide v0, 0x3fc3333333333333L    # 0.15

    .line 31
    .line 32
    .line 33
    .line 34
    .line 35
    :catch_0
    :cond_0
    iput-wide v0, p0, Lv1/a;->b:D

    .line 36
    .line 37
    const/4 p1, 0x1

    .line 38
    iput-boolean p1, p0, Lv1/a;->c:Z

    .line 39
    .line 40
    iput-boolean p1, p0, Lv1/a;->d:Z

    .line 41
    .line 42
    return-void
.end method


# virtual methods
.method public final a()Lv1/d;
    .locals 7

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-boolean v1, p0, Lv1/a;->d:Z

    .line 3
    .line 4
    if-eqz v1, :cond_0

    .line 5
    .line 6
    new-instance v1, LB/l;

    .line 7
    .line 8
    const/16 v2, 0x8

    .line 9
    .line 10
    invoke-direct {v1, v2, v0}, LB/l;-><init>(IB)V

    .line 11
    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    new-instance v1, Lf1/d;

    .line 15
    .line 16
    const/16 v2, 0x14

    .line 17
    .line 18
    invoke-direct {v1, v2}, Lf1/d;-><init>(I)V

    .line 19
    .line 20
    .line 21
    :goto_0
    iget-boolean v2, p0, Lv1/a;->c:Z

    .line 22
    .line 23
    if-eqz v2, :cond_4

    .line 24
    .line 25
    iget-wide v2, p0, Lv1/a;->b:D

    .line 26
    .line 27
    const-wide/16 v4, 0x0

    .line 28
    .line 29
    cmpl-double v6, v2, v4

    .line 30
    .line 31
    if-lez v6, :cond_2

    .line 32
    .line 33
    iget-object v0, p0, Lv1/a;->a:Landroid/content/Context;

    .line 34
    .line 35
    sget-object v4, LB1/f;->a:Landroid/graphics/Bitmap$Config;

    .line 36
    .line 37
    :try_start_0
    const-class v4, Landroid/app/ActivityManager;

    .line 38
    .line 39
    invoke-static {v0, v4}, Lj/e;->l(Landroid/content/Context;Ljava/lang/Class;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    invoke-static {v4}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    check-cast v4, Landroid/app/ActivityManager;

    .line 47
    .line 48
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    .line 53
    .line 54
    const/high16 v5, 0x100000

    .line 55
    .line 56
    and-int/2addr v0, v5

    .line 57
    if-eqz v0, :cond_1

    .line 58
    .line 59
    invoke-virtual {v4}, Landroid/app/ActivityManager;->getLargeMemoryClass()I

    .line 60
    .line 61
    .line 62
    move-result v0

    .line 63
    goto :goto_1

    .line 64
    :cond_1
    invoke-virtual {v4}, Landroid/app/ActivityManager;->getMemoryClass()I

    .line 65
    .line 66
    .line 67
    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 68
    goto :goto_1

    .line 69
    :catch_0
    const/16 v0, 0x100

    .line 70
    .line 71
    :goto_1
    int-to-double v4, v0

    .line 72
    mul-double v2, v2, v4

    .line 73
    .line 74
    const/16 v0, 0x400

    .line 75
    .line 76
    int-to-double v4, v0

    .line 77
    mul-double v2, v2, v4

    .line 78
    .line 79
    mul-double v2, v2, v4

    .line 80
    .line 81
    double-to-int v0, v2

    .line 82
    :cond_2
    if-lez v0, :cond_3

    .line 83
    .line 84
    new-instance v2, Lv1/g;

    .line 85
    .line 86
    invoke-direct {v2, v0, v1}, Lv1/g;-><init>(ILv1/j;)V

    .line 87
    .line 88
    .line 89
    goto :goto_2

    .line 90
    :cond_3
    new-instance v2, Lh/M;

    .line 91
    .line 92
    invoke-direct {v2, v1}, Lh/M;-><init>(Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    goto :goto_2

    .line 96
    :cond_4
    new-instance v2, Lh/M;

    .line 97
    .line 98
    invoke-direct {v2, v1}, Lh/M;-><init>(Ljava/lang/Object;)V

    .line 99
    .line 100
    .line 101
    :goto_2
    new-instance v0, Lv1/d;

    .line 102
    .line 103
    invoke-direct {v0, v2, v1}, Lv1/d;-><init>(Lv1/i;Lv1/j;)V

    .line 104
    .line 105
    .line 106
    return-object v0
.end method
