.class public final LY/o;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LY/o;->a:I

    iput-object p2, p0, LY/o;->b:Ljava/lang/Object;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    .line 1
    iget v0, p0, LY/o;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object p1, p0, LY/o;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p1, Lh/A;

    .line 9
    .line 10
    invoke-virtual {p1}, Lh/A;->g()V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    invoke-virtual {p0}, Landroid/content/BroadcastReceiver;->isInitialStickyBroadcast()Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-nez v0, :cond_0

    .line 19
    .line 20
    iget-object v0, p0, LY/o;->b:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v0, Lf0/e;

    .line 23
    .line 24
    iget-object v1, v0, Lf0/e;->i:LV/c;

    .line 25
    .line 26
    iget-object v2, v0, Lf0/e;->h:LE/d;

    .line 27
    .line 28
    invoke-static {p1, p2, v1, v2}, Lf0/b;->c(Landroid/content/Context;Landroid/content/Intent;LV/c;LE/d;)Lf0/b;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-virtual {v0, p1}, Lf0/e;->a(Lf0/b;)V

    .line 33
    .line 34
    .line 35
    :cond_0
    return-void

    .line 36
    :pswitch_1
    const-string p2, "connectivity"

    .line 37
    .line 38
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p2

    .line 42
    check-cast p2, Landroid/net/ConnectivityManager;

    .line 43
    .line 44
    const/4 v0, 0x5

    .line 45
    const/4 v1, 0x0

    .line 46
    if-nez p2, :cond_1

    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_1
    :try_start_0
    invoke-virtual {p2}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    .line 50
    .line 51
    .line 52
    move-result-object p2
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 53
    const/4 v2, 0x1

    .line 54
    if-eqz p2, :cond_7

    .line 55
    .line 56
    invoke-virtual {p2}, Landroid/net/NetworkInfo;->isConnected()Z

    .line 57
    .line 58
    .line 59
    move-result v3

    .line 60
    if-nez v3, :cond_2

    .line 61
    .line 62
    goto :goto_0

    .line 63
    :cond_2
    invoke-virtual {p2}, Landroid/net/NetworkInfo;->getType()I

    .line 64
    .line 65
    .line 66
    move-result v3

    .line 67
    const/4 v4, 0x2

    .line 68
    const/16 v5, 0x9

    .line 69
    .line 70
    const/4 v6, 0x6

    .line 71
    const/4 v7, 0x4

    .line 72
    if-eqz v3, :cond_6

    .line 73
    .line 74
    if-eq v3, v2, :cond_5

    .line 75
    .line 76
    if-eq v3, v7, :cond_6

    .line 77
    .line 78
    if-eq v3, v0, :cond_6

    .line 79
    .line 80
    if-eq v3, v6, :cond_4

    .line 81
    .line 82
    if-eq v3, v5, :cond_3

    .line 83
    .line 84
    const/16 v1, 0x8

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_3
    const/4 v1, 0x7

    .line 88
    goto :goto_1

    .line 89
    :cond_4
    :pswitch_2
    const/4 v1, 0x5

    .line 90
    goto :goto_1

    .line 91
    :cond_5
    :pswitch_3
    const/4 v1, 0x2

    .line 92
    goto :goto_1

    .line 93
    :cond_6
    invoke-virtual {p2}, Landroid/net/NetworkInfo;->getSubtype()I

    .line 94
    .line 95
    .line 96
    move-result p2

    .line 97
    packed-switch p2, :pswitch_data_1

    .line 98
    .line 99
    .line 100
    :pswitch_4
    const/4 v1, 0x6

    .line 101
    goto :goto_1

    .line 102
    :pswitch_5
    sget p2, LY/x;->a:I

    .line 103
    .line 104
    const/16 v2, 0x1d

    .line 105
    .line 106
    if-lt p2, v2, :cond_8

    .line 107
    .line 108
    const/16 v1, 0x9

    .line 109
    .line 110
    goto :goto_1

    .line 111
    :pswitch_6
    const/4 v1, 0x4

    .line 112
    goto :goto_1

    .line 113
    :pswitch_7
    const/4 p2, 0x3

    .line 114
    const/4 v1, 0x3

    .line 115
    goto :goto_1

    .line 116
    :cond_7
    :goto_0
    const/4 v1, 0x1

    .line 117
    goto :goto_1

    .line 118
    :catch_0
    nop

    .line 119
    :cond_8
    :goto_1
    sget p2, LY/x;->a:I

    .line 120
    .line 121
    const/16 v2, 0x1f

    .line 122
    .line 123
    iget-object v3, p0, LY/o;->b:Ljava/lang/Object;

    .line 124
    .line 125
    check-cast v3, LY/p;

    .line 126
    .line 127
    if-lt p2, v2, :cond_9

    .line 128
    .line 129
    if-ne v1, v0, :cond_9

    .line 130
    .line 131
    :try_start_1
    const-string p2, "phone"

    .line 132
    .line 133
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 134
    .line 135
    .line 136
    move-result-object p2

    .line 137
    check-cast p2, Landroid/telephony/TelephonyManager;

    .line 138
    .line 139
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 140
    .line 141
    .line 142
    new-instance v1, LY/n;

    .line 143
    .line 144
    invoke-direct {v1, v3}, LY/n;-><init>(LY/p;)V

    .line 145
    .line 146
    .line 147
    invoke-static {p1}, LC/d;->m(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    .line 148
    .line 149
    .line 150
    move-result-object p1

    .line 151
    invoke-static {p2, p1, v1}, LE/c;->r(Landroid/telephony/TelephonyManager;Ljava/util/concurrent/Executor;LY/n;)V

    .line 152
    .line 153
    .line 154
    invoke-static {p2, v1}, LE/c;->q(Landroid/telephony/TelephonyManager;LY/n;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 155
    .line 156
    .line 157
    goto :goto_2

    .line 158
    :catch_1
    invoke-static {v0, v3}, LY/p;->a(ILY/p;)V

    .line 159
    .line 160
    .line 161
    goto :goto_2

    .line 162
    :cond_9
    invoke-static {v1, v3}, LY/p;->a(ILY/p;)V

    .line 163
    .line 164
    .line 165
    :goto_2
    return-void

    .line 166
    nop

    .line 167
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch

    .line 168
    .line 169
    .line 170
    .line 171
    .line 172
    .line 173
    .line 174
    .line 175
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_2
        :pswitch_6
        :pswitch_6
        :pswitch_4
        :pswitch_6
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method
