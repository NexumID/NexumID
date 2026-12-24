.class public final Ld0/a;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final g:Ld0/A;

.field public final h:Landroid/os/Handler;

.field public final synthetic i:Ld0/b;


# direct methods
.method public constructor <init>(Ld0/b;Landroid/os/Handler;Ld0/A;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ld0/a;->i:Ld0/b;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p2, p0, Ld0/a;->h:Landroid/os/Handler;

    .line 7
    .line 8
    iput-object p3, p0, Ld0/a;->g:Ld0/A;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 1
    const-string p1, "android.media.AUDIO_BECOMING_NOISY"

    .line 2
    .line 3
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    if-eqz p1, :cond_0

    .line 12
    .line 13
    iget-object p1, p0, Ld0/a;->h:Landroid/os/Handler;

    .line 14
    .line 15
    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method public final run()V
    .locals 4

    .line 1
    iget-object v0, p0, Ld0/a;->i:Ld0/b;

    .line 2
    .line 3
    iget-boolean v0, v0, Ld0/b;->a:Z

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-object v0, p0, Ld0/a;->g:Ld0/A;

    .line 8
    .line 9
    iget-object v0, v0, Ld0/A;->g:Ld0/D;

    .line 10
    .line 11
    const/4 v1, 0x3

    .line 12
    const/4 v2, 0x0

    .line 13
    const/4 v3, -0x1

    .line 14
    invoke-virtual {v0, v3, v1, v2}, Ld0/D;->a0(IIZ)V

    .line 15
    .line 16
    .line 17
    :cond_0
    return-void
.end method
