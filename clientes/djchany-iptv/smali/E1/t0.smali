.class public final LE1/t0;
.super LS1/h;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public k:I

.field public final synthetic l:Z

.field public final synthetic m:Lh/l;


# direct methods
.method public constructor <init>(ZLh/l;LQ1/d;)V
    .locals 0

    .line 1
    iput-boolean p1, p0, LE1/t0;->l:Z

    .line 2
    .line 3
    iput-object p2, p0, LE1/t0;->m:Lh/l;

    .line 4
    .line 5
    const/4 p1, 0x2

    .line 6
    invoke-direct {p0, p1, p3}, LS1/h;-><init>(ILQ1/d;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Li2/r;

    .line 2
    .line 3
    check-cast p2, LQ1/d;

    .line 4
    .line 5
    invoke-virtual {p0, p2, p1}, LE1/t0;->k(LQ1/d;Ljava/lang/Object;)LQ1/d;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, LE1/t0;

    .line 10
    .line 11
    sget-object p2, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LE1/t0;->l(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    return-object p1
.end method

.method public final k(LQ1/d;Ljava/lang/Object;)LQ1/d;
    .locals 2

    .line 1
    new-instance p2, LE1/t0;

    .line 2
    .line 3
    iget-boolean v0, p0, LE1/t0;->l:Z

    .line 4
    .line 5
    iget-object v1, p0, LE1/t0;->m:Lh/l;

    .line 6
    .line 7
    invoke-direct {p2, v0, v1, p1}, LE1/t0;-><init>(ZLh/l;LQ1/d;)V

    .line 8
    .line 9
    .line 10
    return-object p2
.end method

.method public final l(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 1
    sget-object v0, LR1/a;->g:LR1/a;

    .line 2
    .line 3
    iget v1, p0, LE1/t0;->k:I

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    if-eqz v1, :cond_1

    .line 8
    .line 9
    if-ne v1, v3, :cond_0

    .line 10
    .line 11
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 16
    .line 17
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 18
    .line 19
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p1

    .line 23
    :cond_1
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    iput v3, p0, LE1/t0;->k:I

    .line 27
    .line 28
    sget-object p1, Li2/C;->a:Lo2/e;

    .line 29
    .line 30
    sget-object p1, Lo2/d;->i:Lo2/d;

    .line 31
    .line 32
    new-instance v1, LE1/w0;

    .line 33
    .line 34
    const/4 v4, 0x2

    .line 35
    invoke-direct {v1, v4, v2}, LS1/h;-><init>(ILQ1/d;)V

    .line 36
    .line 37
    .line 38
    invoke-static {p1, v1, p0}, Li2/u;->r(LQ1/i;LY1/p;LQ1/d;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    if-ne p1, v0, :cond_2

    .line 43
    .line 44
    return-object v0

    .line 45
    :cond_2
    :goto_0
    check-cast p1, LE1/s0;

    .line 46
    .line 47
    sget-object v0, LM1/k;->a:LM1/k;

    .line 48
    .line 49
    iget-object v1, p0, LE1/t0;->m:Lh/l;

    .line 50
    .line 51
    if-eqz p1, :cond_6

    .line 52
    .line 53
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v4

    iget v4, v4, Landroid/content/pm/PackageInfo;->versionCode:I

    .line 54
    iget v5, p1, LE1/s0;->a:I

    .line 55
    .line 56
    if-le v5, v4, :cond_6

    .line 57
    .line 58
    iget-object v4, p1, LE1/s0;->c:Ljava/lang/String;

    .line 59
    .line 60
    invoke-static {v4}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 61
    .line 62
    .line 63
    move-result v4

    .line 64
    if-eqz v4, :cond_3

    .line 65
    .line 66
    goto :goto_1

    .line 67
    :cond_3
    sput-boolean v3, Ly2/d;->e:Z

    .line 68
    .line 69
    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    if-eqz v3, :cond_4

    .line 74
    .line 75
    return-object v0

    .line 76
    :cond_4
    new-instance v3, Lh/h;

    .line 77
    .line 78
    invoke-direct {v3, v1}, Lh/h;-><init>(Landroid/content/Context;)V

    .line 79
    .line 80
    .line 81
    iget-object v4, p1, LE1/s0;->b:Ljava/lang/String;

    .line 82
    .line 83
    const-string v5, "Nueva versi\u00f3n "

    .line 84
    .line 85
    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v4

    .line 89
    invoke-virtual {v3, v4}, Lh/h;->setTitle(Ljava/lang/CharSequence;)Lh/h;

    .line 90
    .line 91
    .line 92
    move-result-object v3

    .line 93
    iget-object v4, p1, LE1/s0;->e:Ljava/lang/String;

    .line 94
    .line 95
    invoke-static {v4}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 96
    .line 97
    .line 98
    move-result v5

    .line 99
    if-eqz v5, :cond_5

    .line 100
    .line 101
    const-string v4, "Hay una actualizaci\u00f3n disponible de DJ Chany IPTV."

    .line 102
    .line 103
    :cond_5
    iget-object v5, v3, Lh/h;->a:Lh/d;

    .line 104
    .line 105
    iput-object v4, v5, Lh/d;->f:Ljava/lang/String;

    .line 106
    .line 107
    new-instance v4, LE1/K;

    .line 108
    .line 109
    const/4 v6, 0x3

    .line 110
    invoke-direct {v4, v1, v6, p1}, LE1/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 111
    .line 112
    .line 113
    const-string p1, "Actualizar"

    .line 114
    .line 115
    iput-object p1, v5, Lh/d;->g:Ljava/lang/CharSequence;

    .line 116
    .line 117
    iput-object v4, v5, Lh/d;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 118
    .line 119
    const-string p1, "M\u00e1s tarde"

    .line 120
    .line 121
    iput-object p1, v5, Lh/d;->i:Ljava/lang/CharSequence;

    .line 122
    .line 123
    iput-object v2, v5, Lh/d;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 124
    .line 125
    invoke-virtual {v3}, Lh/h;->a()Lh/i;

    .line 126
    .line 127
    .line 128
    return-object v0

    .line 129
    :cond_6
    :goto_1
    iget-boolean p1, p0, LE1/t0;->l:Z

    .line 130
    .line 131
    if-eqz p1, :cond_7

    .line 132
    .line 133
    const-string p1, "Ya tienes la \u00faltima versi\u00f3n"

    .line 134
    .line 135
    invoke-static {v1, p1}, LE1/r0;->h(Landroid/content/Context;Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    :cond_7
    return-object v0
.end method
