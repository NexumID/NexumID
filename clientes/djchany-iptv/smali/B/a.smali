.class public final LB/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:I

.field public h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p2, p0, LB/a;->g:I

    iput-object p1, p0, LB/a;->h:Ljava/lang/Object;

    iput-object p3, p0, LB/a;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lm2/g;Ljava/lang/Runnable;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, LB/a;->g:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LB/a;->i:Ljava/lang/Object;

    iput-object p2, p0, LB/a;->h:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 1
    const/4 v0, 0x2

    .line 2
    const/4 v1, 0x1

    .line 3
    const/4 v2, 0x0

    .line 4
    iget-object v3, p0, LB/a;->i:Ljava/lang/Object;

    .line 5
    .line 6
    iget v4, p0, LB/a;->g:I

    .line 7
    .line 8
    packed-switch v4, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    :try_start_0
    sget-object v4, Lu/b;->d:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    .line 13
    iget-object v5, p0, LB/a;->h:Ljava/lang/Object;

    .line 14
    .line 15
    if-eqz v4, :cond_0

    .line 16
    .line 17
    const/4 v6, 0x3

    .line 18
    :try_start_1
    new-array v6, v6, [Ljava/lang/Object;

    .line 19
    .line 20
    aput-object v3, v6, v2

    .line 21
    .line 22
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 23
    .line 24
    aput-object v2, v6, v1

    .line 25
    .line 26
    const-string v1, "AppCompat recreation"

    .line 27
    .line 28
    aput-object v1, v6, v0

    .line 29
    .line 30
    invoke-virtual {v4, v5, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    goto :goto_2

    .line 34
    :catchall_0
    move-exception v0

    .line 35
    goto :goto_0

    .line 36
    :catch_0
    move-exception v0

    .line 37
    goto :goto_1

    .line 38
    :cond_0
    sget-object v4, Lu/b;->e:Ljava/lang/reflect/Method;

    .line 39
    .line 40
    new-array v0, v0, [Ljava/lang/Object;

    .line 41
    .line 42
    aput-object v3, v0, v2

    .line 43
    .line 44
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 45
    .line 46
    aput-object v2, v0, v1

    .line 47
    .line 48
    invoke-virtual {v4, v5, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 49
    .line 50
    .line 51
    goto :goto_2

    .line 52
    :goto_0
    const-string v1, "ActivityRecreator"

    .line 53
    .line 54
    const-string v2, "Exception while invoking performStopActivity"

    .line 55
    .line 56
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 57
    .line 58
    .line 59
    goto :goto_2

    .line 60
    :goto_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    const-class v2, Ljava/lang/RuntimeException;

    .line 65
    .line 66
    if-ne v1, v2, :cond_2

    .line 67
    .line 68
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    if-eqz v1, :cond_2

    .line 73
    .line 74
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v1

    .line 78
    const-string v2, "Unable to stop"

    .line 79
    .line 80
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 81
    .line 82
    .line 83
    move-result v1

    .line 84
    if-nez v1, :cond_1

    .line 85
    .line 86
    goto :goto_2

    .line 87
    :cond_1
    throw v0

    .line 88
    :cond_2
    :goto_2
    return-void

    .line 89
    :pswitch_0
    iget-object v0, p0, LB/a;->h:Ljava/lang/Object;

    .line 90
    .line 91
    check-cast v0, Landroid/app/Application;

    .line 92
    .line 93
    check-cast v3, Lu/a;

    .line 94
    .line 95
    invoke-virtual {v0, v3}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 96
    .line 97
    .line 98
    return-void

    .line 99
    :pswitch_1
    iget-object v0, p0, LB/a;->h:Ljava/lang/Object;

    .line 100
    .line 101
    check-cast v0, Lu/a;

    .line 102
    .line 103
    iput-object v3, v0, Lu/a;->a:Ljava/lang/Object;

    .line 104
    .line 105
    return-void

    .line 106
    :cond_3
    :pswitch_2
    :try_start_2
    iget-object v0, p0, LB/a;->h:Ljava/lang/Object;

    .line 107
    .line 108
    check-cast v0, Ljava/lang/Runnable;

    .line 109
    .line 110
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 111
    .line 112
    .line 113
    goto :goto_3

    .line 114
    :catchall_1
    move-exception v0

    .line 115
    sget-object v4, LQ1/j;->g:LQ1/j;

    .line 116
    .line 117
    invoke-static {v4, v0}, Li2/u;->i(LQ1/i;Ljava/lang/Throwable;)V

    .line 118
    .line 119
    .line 120
    :goto_3
    move-object v0, v3

    .line 121
    check-cast v0, Lm2/g;

    .line 122
    .line 123
    invoke-virtual {v0}, Lm2/g;->v()Ljava/lang/Runnable;

    .line 124
    .line 125
    .line 126
    move-result-object v4

    .line 127
    if-nez v4, :cond_4

    .line 128
    .line 129
    goto :goto_4

    .line 130
    :cond_4
    iput-object v4, p0, LB/a;->h:Ljava/lang/Object;

    .line 131
    .line 132
    add-int/2addr v2, v1

    .line 133
    const/16 v4, 0x10

    .line 134
    .line 135
    if-lt v2, v4, :cond_3

    .line 136
    .line 137
    iget-object v4, v0, Lm2/g;->j:Li2/o;

    .line 138
    .line 139
    invoke-virtual {v4, v0}, Li2/o;->n(LQ1/i;)Z

    .line 140
    .line 141
    .line 142
    move-result v5

    .line 143
    if-eqz v5, :cond_3

    .line 144
    .line 145
    invoke-virtual {v4, v0, p0}, Li2/o;->j(LQ1/i;Ljava/lang/Runnable;)V

    .line 146
    .line 147
    .line 148
    :goto_4
    return-void

    .line 149
    :pswitch_3
    iget-object v0, p0, LB/a;->h:Ljava/lang/Object;

    .line 150
    .line 151
    check-cast v0, Li2/g;

    .line 152
    .line 153
    check-cast v3, Lj2/c;

    .line 154
    .line 155
    invoke-virtual {v0, v3}, Li2/g;->E(Li2/o;)V

    .line 156
    .line 157
    .line 158
    return-void

    .line 159
    :pswitch_4
    iget-object v0, p0, LB/a;->h:Ljava/lang/Object;

    .line 160
    .line 161
    check-cast v0, LB/i;

    .line 162
    .line 163
    invoke-virtual {v0, v3}, LB/i;->a(Ljava/lang/Object;)V

    .line 164
    .line 165
    .line 166
    return-void

    .line 167
    :pswitch_5
    iget-object v0, p0, LB/a;->h:Ljava/lang/Object;

    .line 168
    .line 169
    check-cast v0, Lh/M;

    .line 170
    .line 171
    iget-object v0, v0, Lh/M;->g:Ljava/lang/Object;

    .line 172
    .line 173
    check-cast v0, LP0/e;

    .line 174
    .line 175
    if-eqz v0, :cond_5

    .line 176
    .line 177
    check-cast v3, Landroid/graphics/Typeface;

    .line 178
    .line 179
    invoke-virtual {v0, v3}, LP0/e;->e(Landroid/graphics/Typeface;)V

    .line 180
    .line 181
    .line 182
    :cond_5
    return-void

    .line 183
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
