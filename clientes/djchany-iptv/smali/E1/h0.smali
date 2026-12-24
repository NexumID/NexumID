.class public final synthetic LE1/h0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/l;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p2, p0, LE1/h0;->g:I

    iput-object p1, p0, LE1/h0;->h:Ljava/lang/Object;

    iput-object p3, p0, LE1/h0;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 1
    const/4 v0, 0x0

    .line 2
    sget-object v1, LM1/k;->a:LM1/k;

    .line 3
    .line 4
    iget-object v2, p0, LE1/h0;->h:Ljava/lang/Object;

    .line 5
    .line 6
    iget-object v3, p0, LE1/h0;->i:Ljava/lang/Object;

    .line 7
    .line 8
    iget v4, p0, LE1/h0;->g:I

    .line 9
    .line 10
    packed-switch v4, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    check-cast p1, Ljava/lang/Throwable;

    .line 14
    .line 15
    check-cast v3, Lp2/c;

    .line 16
    .line 17
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    check-cast v2, Lp2/d;

    .line 21
    .line 22
    invoke-virtual {v2, v0}, Lp2/d;->c(Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    return-object v1

    .line 26
    :pswitch_0
    check-cast p1, Ljava/lang/Throwable;

    .line 27
    .line 28
    check-cast v2, Lj2/c;

    .line 29
    .line 30
    iget-object p1, v2, Lj2/c;->i:Landroid/os/Handler;

    .line 31
    .line 32
    check-cast v3, LB/a;

    .line 33
    .line 34
    invoke-virtual {p1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 35
    .line 36
    .line 37
    return-object v1

    .line 38
    :pswitch_1
    check-cast p1, Ljava/lang/String;

    .line 39
    .line 40
    sget v4, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 41
    .line 42
    const-string v4, "it"

    .line 43
    .line 44
    invoke-static {p1, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    sget-object v4, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 48
    .line 49
    if-eqz v4, :cond_2

    .line 50
    .line 51
    const-string v0, "pin"

    .line 52
    .line 53
    const-string v5, "0000"

    .line 54
    .line 55
    invoke-interface {v4, v0, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    if-nez v0, :cond_0

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_0
    move-object v5, v0

    .line 63
    :goto_0
    invoke-virtual {p1, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result p1

    .line 67
    if-eqz p1, :cond_1

    .line 68
    .line 69
    check-cast v2, LY1/a;

    .line 70
    .line 71
    invoke-interface {v2}, LY1/a;->a()Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    goto :goto_1

    .line 75
    :cond_1
    const-string p1, "PIN incorrecto"

    .line 76
    .line 77
    check-cast v3, Lcom/djchany/iptv/ui/SettingsActivity;

    .line 78
    .line 79
    invoke-static {v3, p1}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    :goto_1
    return-object v1

    .line 83
    :cond_2
    const-string p1, "sp"

    .line 84
    .line 85
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    throw v0

    .line 89
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
