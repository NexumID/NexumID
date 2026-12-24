.class public final synthetic LE1/f0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/l;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/SettingsActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/SettingsActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/f0;->g:I

    iput-object p1, p0, LE1/f0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 1
    sget-object v0, LM1/k;->a:LM1/k;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "sp"

    .line 5
    .line 6
    iget-object v3, p0, LE1/f0;->h:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 7
    .line 8
    const-string v4, "it"

    .line 9
    .line 10
    iget v5, p0, LE1/f0;->g:I

    .line 11
    .line 12
    check-cast p1, Ljava/lang/String;

    .line 13
    .line 14
    packed-switch v5, :pswitch_data_0

    .line 15
    .line 16
    .line 17
    sget v5, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 18
    .line 19
    invoke-static {p1, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 23
    .line 24
    .line 25
    move-result v4

    .line 26
    const/4 v5, 0x4

    .line 27
    if-gt v5, v4, :cond_3

    .line 28
    .line 29
    const/16 v5, 0x9

    .line 30
    .line 31
    if-ge v4, v5, :cond_3

    .line 32
    .line 33
    const/4 v4, 0x0

    .line 34
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 35
    .line 36
    .line 37
    move-result v5

    .line 38
    if-ge v4, v5, :cond_1

    .line 39
    .line 40
    invoke-virtual {p1, v4}, Ljava/lang/String;->charAt(I)C

    .line 41
    .line 42
    .line 43
    move-result v5

    .line 44
    invoke-static {v5}, Ljava/lang/Character;->isDigit(C)Z

    .line 45
    .line 46
    .line 47
    move-result v5

    .line 48
    if-nez v5, :cond_0

    .line 49
    .line 50
    goto :goto_1

    .line 51
    :cond_0
    add-int/lit8 v4, v4, 0x1

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_1
    sget-object v4, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 55
    .line 56
    if-eqz v4, :cond_2

    .line 57
    .line 58
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    const-string v2, "pin"

    .line 63
    .line 64
    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 69
    .line 70
    .line 71
    const-string p1, "PIN cambiado"

    .line 72
    .line 73
    invoke-static {v3, p1}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    goto :goto_2

    .line 77
    :cond_2
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    throw v1

    .line 81
    :cond_3
    :goto_1
    const-string p1, "El PIN debe tener entre 4 y 8 n\u00fameros"

    .line 82
    .line 83
    invoke-static {v3, p1}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    :goto_2
    return-object v0

    .line 87
    :pswitch_0
    sget v5, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 88
    .line 89
    invoke-static {p1, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    invoke-static {p1}, Lh2/g;->X0(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    const-string v4, "v"

    .line 101
    .line 102
    invoke-static {p1, v4}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    sget-object v4, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 106
    .line 107
    if-eqz v4, :cond_4

    .line 108
    .line 109
    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 110
    .line 111
    .line 112
    move-result-object v1

    .line 113
    const-string v2, "ua"

    .line 114
    .line 115
    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 116
    .line 117
    .line 118
    move-result-object p1

    .line 119
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 120
    .line 121
    .line 122
    const-string p1, "Guardado. Reinicia la app para aplicarlo en todas las conexiones."

    .line 123
    .line 124
    invoke-static {v3, p1}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 125
    .line 126
    .line 127
    return-object v0

    .line 128
    :cond_4
    invoke-static {v2}, LZ1/g;->h(Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    throw v1

    .line 132
    nop

    .line 133
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
