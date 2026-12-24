.class public final synthetic Ln1/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/a;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Le0/d;


# direct methods
.method public synthetic constructor <init>(Le0/d;I)V
    .locals 0

    .line 1
    iput p2, p0, Ln1/d;->g:I

    iput-object p1, p0, Ln1/d;->h:Le0/d;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 4

    .line 1
    iget v0, p0, Ln1/d;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Ln1/d;->h:Le0/d;

    .line 7
    .line 8
    sget-object v1, LB1/l;->a:LB1/l;

    .line 9
    .line 10
    iget-object v0, v0, Le0/d;->b:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v0, Landroid/content/Context;

    .line 13
    .line 14
    monitor-enter v1

    .line 15
    :try_start_0
    sget-object v2, LB1/l;->b:Lp1/j;

    .line 16
    .line 17
    if-nez v2, :cond_1

    .line 18
    .line 19
    new-instance v2, Lp1/a;

    .line 20
    .line 21
    invoke-direct {v2}, Lp1/a;-><init>()V

    .line 22
    .line 23
    .line 24
    sget-object v3, LB1/f;->a:Landroid/graphics/Bitmap$Config;

    .line 25
    .line 26
    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    if-eqz v0, :cond_0

    .line 31
    .line 32
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 33
    .line 34
    .line 35
    const-string v3, "image_cache"

    .line 36
    .line 37
    invoke-static {v0, v3}, LW1/a;->r0(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    sget-object v3, LD2/y;->h:Ljava/lang/String;

    .line 42
    .line 43
    invoke-static {v0}, LB2/a;->q(Ljava/io/File;)LD2/y;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    iput-object v0, v2, Lp1/a;->a:LD2/y;

    .line 48
    .line 49
    invoke-virtual {v2}, Lp1/a;->a()Lp1/j;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    sput-object v2, LB1/l;->b:Lp1/j;

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :catchall_0
    move-exception v0

    .line 57
    goto :goto_1

    .line 58
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 59
    .line 60
    const-string v2, "cacheDir == null"

    .line 61
    .line 62
    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    :cond_1
    :goto_0
    monitor-exit v1

    .line 67
    return-object v2

    .line 68
    :goto_1
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 69
    throw v0

    .line 70
    :pswitch_0
    new-instance v0, Lv1/a;

    .line 71
    .line 72
    iget-object v1, p0, Ln1/d;->h:Le0/d;

    .line 73
    .line 74
    iget-object v1, v1, Le0/d;->b:Ljava/lang/Object;

    .line 75
    .line 76
    check-cast v1, Landroid/content/Context;

    .line 77
    .line 78
    invoke-direct {v0, v1}, Lv1/a;-><init>(Landroid/content/Context;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v0}, Lv1/a;->a()Lv1/d;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    return-object v0

    .line 86
    nop

    .line 87
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
