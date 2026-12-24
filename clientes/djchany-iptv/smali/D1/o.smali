.class public final LD1/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lq2/o;


# virtual methods
.method public final a(Lv2/f;)Lq2/v;
    .locals 5

    .line 1
    iget-object v0, p1, Lv2/f;->e:Le0/d;

    .line 2
    .line 3
    iget-object v1, v0, Le0/d;->d:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Lq2/l;

    .line 6
    .line 7
    const-string v2, "User-Agent"

    .line 8
    .line 9
    invoke-virtual {v1, v2}, Lq2/l;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    if-nez v1, :cond_4

    .line 14
    .line 15
    invoke-virtual {v0}, Le0/d;->j()LB/g;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    sget-object v1, Ly2/l;->g:Landroid/content/SharedPreferences;

    .line 20
    .line 21
    const/4 v3, 0x0

    .line 22
    if-eqz v1, :cond_3

    .line 23
    .line 24
    const-string v4, "ua"

    .line 25
    .line 26
    invoke-interface {v1, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    if-eqz v1, :cond_1

    .line 31
    .line 32
    invoke-static {v1}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 33
    .line 34
    .line 35
    move-result v4

    .line 36
    if-nez v4, :cond_0

    .line 37
    .line 38
    move-object v3, v1

    .line 39
    :cond_0
    if-nez v3, :cond_2

    .line 40
    .line 41
    :cond_1
    const-string v3, "Mozilla/5.0 (Linux; Android 10) AppleWebKit/537.36 (KHTML, like Gecko) DJChanyIPTV/1.0"

    .line 42
    .line 43
    :cond_2
    invoke-virtual {v0, v2, v3}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v0}, LB/g;->f()Le0/d;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    goto :goto_0

    .line 51
    :cond_3
    const-string p1, "sp"

    .line 52
    .line 53
    invoke-static {p1}, LZ1/g;->h(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    throw v3

    .line 57
    :cond_4
    :goto_0
    invoke-virtual {p1, v0}, Lv2/f;->b(Le0/d;)Lq2/v;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    return-object p1
.end method
