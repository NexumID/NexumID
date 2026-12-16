.class public final synthetic LE1/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/a;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/HomeActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/HomeActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/n;->g:I

    iput-object p1, p0, LE1/n;->h:Lcom/djchany/iptv/ui/HomeActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 9

    .line 1
    const-string v0, "type"

    .line 2
    .line 3
    const-class v1, Lcom/djchany/iptv/ui/BrowseActivity;

    .line 4
    .line 5
    const-string v2, "favorites"

    .line 6
    .line 7
    const-class v3, Lcom/djchany/iptv/ui/SearchActivity;

    .line 8
    .line 9
    const/4 v4, 0x1

    .line 10
    const-string v5, "ctx"

    .line 11
    .line 12
    sget-object v6, LM1/k;->a:LM1/k;

    .line 13
    .line 14
    iget-object v7, p0, LE1/n;->h:Lcom/djchany/iptv/ui/HomeActivity;

    .line 15
    .line 16
    iget v8, p0, LE1/n;->g:I

    .line 17
    .line 18
    packed-switch v8, :pswitch_data_0

    .line 19
    .line 20
    .line 21
    sget v0, Lcom/djchany/iptv/ui/HomeActivity;->I:I

    .line 22
    .line 23
    new-instance v0, Landroid/content/Intent;

    .line 24
    .line 25
    const-class v1, Lcom/djchany/iptv/ui/SettingsActivity;

    .line 26
    .line 27
    invoke-direct {v0, v7, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v7, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 31
    .line 32
    .line 33
    return-object v6

    .line 34
    :pswitch_0
    sget v0, Lcom/djchany/iptv/ui/HomeActivity;->I:I

    .line 35
    .line 36
    invoke-static {v7, v5}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    new-instance v0, Landroid/content/Intent;

    .line 40
    .line 41
    const-class v1, Lcom/djchany/iptv/ui/LoginActivity;

    .line 42
    .line 43
    invoke-direct {v0, v7, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 44
    .line 45
    .line 46
    const-string v1, "manage"

    .line 47
    .line 48
    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    invoke-virtual {v7, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 53
    .line 54
    .line 55
    return-object v6

    .line 56
    :pswitch_1
    sget v0, Lcom/djchany/iptv/ui/HomeActivity;->I:I

    .line 57
    .line 58
    invoke-static {v7, v5}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    new-instance v0, Landroid/content/Intent;

    .line 62
    .line 63
    invoke-direct {v0, v7, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v0, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    invoke-virtual {v7, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 71
    .line 72
    .line 73
    return-object v6

    .line 74
    :pswitch_2
    sget v0, Lcom/djchany/iptv/ui/HomeActivity;->I:I

    .line 75
    .line 76
    invoke-static {v7, v5}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    new-instance v0, Landroid/content/Intent;

    .line 80
    .line 81
    invoke-direct {v0, v7, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 82
    .line 83
    .line 84
    const/4 v1, 0x0

    .line 85
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    invoke-virtual {v7, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 90
    .line 91
    .line 92
    return-object v6

    .line 93
    :pswitch_3
    sget v2, Lcom/djchany/iptv/ui/HomeActivity;->I:I

    .line 94
    .line 95
    sget-object v2, Lcom/djchany/iptv/ui/BrowseActivity;->T:Ljava/util/List;

    .line 96
    .line 97
    invoke-static {v7, v5}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    new-instance v2, Landroid/content/Intent;

    .line 101
    .line 102
    invoke-direct {v2, v7, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 103
    .line 104
    .line 105
    const-string v1, "series"

    .line 106
    .line 107
    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    invoke-virtual {v7, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 112
    .line 113
    .line 114
    return-object v6

    .line 115
    :pswitch_4
    sget v2, Lcom/djchany/iptv/ui/HomeActivity;->I:I

    .line 116
    .line 117
    sget-object v2, Lcom/djchany/iptv/ui/BrowseActivity;->T:Ljava/util/List;

    .line 118
    .line 119
    invoke-static {v7, v5}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    new-instance v2, Landroid/content/Intent;

    .line 123
    .line 124
    invoke-direct {v2, v7, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 125
    .line 126
    .line 127
    const-string v1, "vod"

    .line 128
    .line 129
    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 130
    .line 131
    .line 132
    move-result-object v0

    .line 133
    invoke-virtual {v7, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 134
    .line 135
    .line 136
    return-object v6

    .line 137
    :pswitch_5
    sget v0, Lcom/djchany/iptv/ui/HomeActivity;->I:I

    .line 138
    .line 139
    new-instance v0, Landroid/content/Intent;

    .line 140
    .line 141
    const-class v1, Lcom/djchany/iptv/ui/LiveActivity;

    .line 142
    .line 143
    invoke-direct {v0, v7, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 144
    .line 145
    .line 146
    invoke-virtual {v7, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 147
    .line 148
    .line 149
    return-object v6

    .line 150
    nop

    .line 151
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
