.class public final synthetic LD1/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/l;


# instance fields
.field public final synthetic g:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, LD1/b;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 1
    const-string v0, "it"

    .line 2
    .line 3
    const-string v1, "sp"

    .line 4
    .line 5
    sget-object v2, LM1/k;->a:LM1/k;

    .line 6
    .line 7
    const-string v3, "%02x"

    .line 8
    .line 9
    const/4 v4, 0x0

    .line 10
    const/4 v5, 0x0

    .line 11
    const/4 v6, 0x1

    .line 12
    iget v7, p0, LD1/b;->g:I

    .line 13
    .line 14
    packed-switch v7, :pswitch_data_0

    .line 15
    .line 16
    .line 17
    check-cast p1, LQ1/g;

    .line 18
    .line 19
    instance-of v0, p1, Li2/o;

    .line 20
    .line 21
    if-eqz v0, :cond_0

    .line 22
    .line 23
    move-object v5, p1

    .line 24
    check-cast v5, Li2/o;

    .line 25
    .line 26
    :cond_0
    return-object v5

    .line 27
    :pswitch_0
    check-cast p1, Ljava/lang/Byte;

    .line 28
    .line 29
    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    .line 30
    .line 31
    .line 32
    new-array v0, v6, [Ljava/lang/Object;

    .line 33
    .line 34
    aput-object p1, v0, v4

    .line 35
    .line 36
    invoke-static {v0, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    invoke-static {v3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    return-object p1

    .line 45
    :pswitch_1
    check-cast p1, Ljava/lang/Integer;

    .line 46
    .line 47
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 48
    .line 49
    .line 50
    move-result p1

    .line 51
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 52
    .line 53
    if-ne p1, v6, :cond_1

    .line 54
    .line 55
    const-string p1, "m3u8"

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_1
    const-string p1, "ts"

    .line 59
    .line 60
    :goto_0
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 61
    .line 62
    if-eqz v0, :cond_2

    .line 63
    .line 64
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    const-string v1, "live_fmt"

    .line 69
    .line 70
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 75
    .line 76
    .line 77
    return-object v2

    .line 78
    :cond_2
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    throw v5

    .line 82
    :pswitch_2
    check-cast p1, Ljava/lang/Integer;

    .line 83
    .line 84
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 85
    .line 86
    .line 87
    move-result p1

    .line 88
    sget v0, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 89
    .line 90
    sget-object v0, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 91
    .line 92
    if-eqz v0, :cond_3

    .line 93
    .line 94
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    const-string v1, "buffer"

    .line 99
    .line 100
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 105
    .line 106
    .line 107
    return-object v2

    .line 108
    :cond_3
    invoke-static {v1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    throw v5

    .line 112
    :pswitch_3
    check-cast p1, LM1/e;

    .line 113
    .line 114
    iget-object p1, p1, LM1/e;->h:Ljava/lang/Object;

    .line 115
    .line 116
    return-object p1

    .line 117
    :pswitch_4
    check-cast p1, LD1/m;

    .line 118
    .line 119
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    iget p1, p1, LD1/m;->c:I

    .line 123
    .line 124
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    return-object p1

    .line 129
    :pswitch_5
    check-cast p1, LD1/m;

    .line 130
    .line 131
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 132
    .line 133
    .line 134
    iget p1, p1, LD1/m;->b:I

    .line 135
    .line 136
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 137
    .line 138
    .line 139
    move-result-object p1

    .line 140
    return-object p1

    .line 141
    :pswitch_6
    check-cast p1, Ljava/lang/Byte;

    .line 142
    .line 143
    invoke-virtual {p1}, Ljava/lang/Byte;->byteValue()B

    .line 144
    .line 145
    .line 146
    new-array v0, v6, [Ljava/lang/Object;

    .line 147
    .line 148
    aput-object p1, v0, v4

    .line 149
    .line 150
    invoke-static {v0, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object p1

    .line 154
    invoke-static {v3, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object p1

    .line 158
    return-object p1

    .line 159
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
