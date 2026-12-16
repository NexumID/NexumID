.class public final synthetic LC1/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/a;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/App;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/App;I)V
    .locals 0

    .line 1
    iput p2, p0, LC1/b;->g:I

    iput-object p1, p0, LC1/b;->h:Lcom/djchany/iptv/App;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 4

    .line 1
    iget-object v0, p0, LC1/b;->h:Lcom/djchany/iptv/App;

    .line 2
    .line 3
    iget v1, p0, LC1/b;->g:I

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    sget v1, Lcom/djchany/iptv/App;->g:I

    .line 9
    .line 10
    new-instance v1, Lp1/a;

    .line 11
    .line 12
    invoke-direct {v1}, Lp1/a;-><init>()V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const-string v2, "getCacheDir(...)"

    .line 20
    .line 21
    invoke-static {v0, v2}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    const-string v2, "images"

    .line 25
    .line 26
    invoke-static {v0, v2}, LW1/a;->r0(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    sget-object v2, LD2/y;->h:Ljava/lang/String;

    .line 31
    .line 32
    invoke-static {v0}, LB2/a;->q(Ljava/io/File;)LD2/y;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    iput-object v0, v1, Lp1/a;->a:LD2/y;

    .line 37
    .line 38
    const-wide/16 v2, 0x0

    .line 39
    .line 40
    iput-wide v2, v1, Lp1/a;->c:D

    .line 41
    .line 42
    const-wide/32 v2, 0xc800000

    .line 43
    .line 44
    .line 45
    iput-wide v2, v1, Lp1/a;->f:J

    .line 46
    .line 47
    invoke-virtual {v1}, Lp1/a;->a()Lp1/j;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    return-object v0

    .line 52
    :pswitch_0
    sget v1, Lcom/djchany/iptv/App;->g:I

    .line 53
    .line 54
    new-instance v1, Lv1/a;

    .line 55
    .line 56
    invoke-direct {v1, v0}, Lv1/a;-><init>(Landroid/content/Context;)V

    .line 57
    .line 58
    .line 59
    const-wide v2, 0x3fc999999999999aL    # 0.2

    .line 60
    .line 61
    .line 62
    .line 63
    .line 64
    iput-wide v2, v1, Lv1/a;->b:D

    .line 65
    .line 66
    invoke-virtual {v1}, Lv1/a;->a()Lv1/d;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    return-object v0

    .line 71
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
