.class public final synthetic LA0/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/f;
.implements Le1/A;
.implements LY/c;
.implements LZ/r;
.implements LY/h;
.implements Lk0/x;
.implements Lq0/m;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, LA0/a;->g:I

    iput-object p2, p0, LA0/a;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Le0/a;Ljava/lang/Object;I)V
    .locals 0

    .line 2
    iput p3, p0, LA0/a;->g:I

    iput-object p2, p0, LA0/a;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Le0/a;Ljava/lang/Object;J)V
    .locals 0

    .line 3
    const/16 p1, 0x10

    iput p1, p0, LA0/a;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LA0/a;->h:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Le0/a;Ln0/r;Ln0/w;Ljava/io/IOException;Z)V
    .locals 0

    .line 4
    const/16 p1, 0xf

    iput p1, p0, LA0/a;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, LA0/a;->h:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .locals 1

    .line 1
    check-cast p1, LS0/a;

    .line 2
    .line 3
    iget-object v0, p0, LA0/a;->h:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, LG1/D;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, LG1/A;->a(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public b(Ljava/lang/Object;)V
    .locals 3

    .line 1
    iget v0, p0, LA0/a;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    :pswitch_0
    check-cast p1, Le0/j;

    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :pswitch_1
    check-cast p1, Le0/j;

    .line 13
    .line 14
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, LA0/a;->h:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v0, Ln0/w;

    .line 20
    .line 21
    iget v0, v0, Ln0/w;->a:I

    .line 22
    .line 23
    iput v0, p1, Le0/j;->v:I

    .line 24
    .line 25
    return-void

    .line 26
    :pswitch_2
    check-cast p1, Le0/j;

    .line 27
    .line 28
    iget v0, p1, Le0/j;->x:I

    .line 29
    .line 30
    iget-object v1, p0, LA0/a;->h:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v1, Ld0/g;

    .line 33
    .line 34
    iget v2, v1, Ld0/g;->g:I

    .line 35
    .line 36
    add-int/2addr v0, v2

    .line 37
    iput v0, p1, Le0/j;->x:I

    .line 38
    .line 39
    iget v0, p1, Le0/j;->y:I

    .line 40
    .line 41
    iget v1, v1, Ld0/g;->e:I

    .line 42
    .line 43
    add-int/2addr v0, v1

    .line 44
    iput v0, p1, Le0/j;->y:I

    .line 45
    .line 46
    return-void

    .line 47
    :pswitch_3
    check-cast p1, Le0/j;

    .line 48
    .line 49
    iget-object v0, p0, LA0/a;->h:Ljava/lang/Object;

    .line 50
    .line 51
    check-cast v0, LV/H;

    .line 52
    .line 53
    iput-object v0, p1, Le0/j;->n:LV/H;

    .line 54
    .line 55
    return-void

    .line 56
    :pswitch_4
    check-cast p1, LV/L;

    .line 57
    .line 58
    iget-object v0, p0, LA0/a;->h:Ljava/lang/Object;

    .line 59
    .line 60
    check-cast v0, Ljava/util/List;

    .line 61
    .line 62
    invoke-interface {p1, v0}, LV/L;->s(Ljava/util/List;)V

    .line 63
    .line 64
    .line 65
    return-void

    .line 66
    :pswitch_5
    check-cast p1, LV/L;

    .line 67
    .line 68
    iget-object v0, p0, LA0/a;->h:Ljava/lang/Object;

    .line 69
    .line 70
    check-cast v0, LV/E;

    .line 71
    .line 72
    invoke-interface {p1, v0}, LV/L;->b(LV/E;)V

    .line 73
    .line 74
    .line 75
    return-void

    .line 76
    :pswitch_6
    check-cast p1, LV/L;

    .line 77
    .line 78
    iget-object v0, p0, LA0/a;->h:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast v0, Ld0/A;

    .line 81
    .line 82
    iget-object v0, v0, Ld0/A;->g:Ld0/D;

    .line 83
    .line 84
    iget-object v0, v0, Ld0/D;->O:LV/C;

    .line 85
    .line 86
    invoke-interface {p1, v0}, LV/L;->B(LV/C;)V

    .line 87
    .line 88
    .line 89
    return-void

    .line 90
    :pswitch_7
    check-cast p1, LV/L;

    .line 91
    .line 92
    iget-object v0, p0, LA0/a;->h:Ljava/lang/Object;

    .line 93
    .line 94
    check-cast v0, LX/c;

    .line 95
    .line 96
    invoke-interface {p1, v0}, LV/L;->A(LX/c;)V

    .line 97
    .line 98
    .line 99
    return-void

    .line 100
    :pswitch_8
    check-cast p1, LV/L;

    .line 101
    .line 102
    iget-object v0, p0, LA0/a;->h:Ljava/lang/Object;

    .line 103
    .line 104
    check-cast v0, LV/Y;

    .line 105
    .line 106
    invoke-interface {p1, v0}, LV/L;->l(LV/Y;)V

    .line 107
    .line 108
    .line 109
    return-void

    .line 110
    :pswitch_9
    check-cast p1, LV/L;

    .line 111
    .line 112
    iget-object v0, p0, LA0/a;->h:Ljava/lang/Object;

    .line 113
    .line 114
    check-cast v0, LV/C;

    .line 115
    .line 116
    invoke-interface {p1, v0}, LV/L;->B(LV/C;)V

    .line 117
    .line 118
    .line 119
    return-void

    .line 120
    nop

    .line 121
    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public c(Ljava/lang/Object;)I
    .locals 5

    .line 1
    check-cast p1, Lk0/o;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LA0/a;->h:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, LV/o;

    .line 9
    .line 10
    iget-object v1, v0, LV/o;->n:Ljava/lang/String;

    .line 11
    .line 12
    iget-object v2, p1, Lk0/o;->b:Ljava/lang/String;

    .line 13
    .line 14
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    const/4 v3, 0x1

    .line 19
    const/4 v4, 0x0

    .line 20
    if-nez v1, :cond_1

    .line 21
    .line 22
    invoke-static {v0}, Lk0/y;->b(LV/o;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-eqz v1, :cond_0

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    const/4 v1, 0x0

    .line 34
    goto :goto_1

    .line 35
    :cond_1
    :goto_0
    const/4 v1, 0x1

    .line 36
    :goto_1
    if-eqz v1, :cond_2

    .line 37
    .line 38
    invoke-virtual {p1, v0, v4}, Lk0/o;->c(LV/o;Z)Z

    .line 39
    .line 40
    .line 41
    move-result p1

    .line 42
    if-eqz p1, :cond_2

    .line 43
    .line 44
    goto :goto_2

    .line 45
    :cond_2
    const/4 v3, 0x0

    .line 46
    :goto_2
    return v3
.end method

.method public d(JLY/q;)V
    .locals 1

    .line 1
    iget-object v0, p0, LA0/a;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, LE/o;

    .line 4
    .line 5
    iget-object v0, v0, LE/o;->h:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v0, [Lv0/F;

    .line 8
    .line 9
    invoke-static {p1, p2, p3, v0}, Lv0/b;->d(JLY/q;[Lv0/F;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public e(ILV/U;[I)LG1/Y;
    .locals 9

    .line 1
    invoke-static {}, LG1/G;->h()LG1/D;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    :goto_0
    iget v2, p2, LV/U;->a:I

    .line 7
    .line 8
    if-ge v1, v2, :cond_0

    .line 9
    .line 10
    new-instance v8, Lq0/g;

    .line 11
    .line 12
    aget v7, p3, v1

    .line 13
    .line 14
    iget-object v2, p0, LA0/a;->h:Ljava/lang/Object;

    .line 15
    .line 16
    move-object v6, v2

    .line 17
    check-cast v6, Lq0/j;

    .line 18
    .line 19
    move-object v2, v8

    .line 20
    move v3, p1

    .line 21
    move-object v4, p2

    .line 22
    move v5, v1

    .line 23
    invoke-direct/range {v2 .. v7}, Lq0/g;-><init>(ILV/U;ILq0/j;I)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, v8}, LG1/A;->a(Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    add-int/lit8 v1, v1, 0x1

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    invoke-virtual {v0}, LG1/D;->g()LG1/Y;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    return-object p1
.end method

.method public f(J)J
    .locals 9

    .line 1
    iget-object v0, p0, LA0/a;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lv0/s;

    .line 4
    .line 5
    iget v1, v0, Lv0/s;->e:I

    .line 6
    .line 7
    int-to-long v1, v1

    .line 8
    mul-long p1, p1, v1

    .line 9
    .line 10
    const-wide/32 v1, 0xf4240

    .line 11
    .line 12
    .line 13
    div-long v3, p1, v1

    .line 14
    .line 15
    iget-wide p1, v0, Lv0/s;->j:J

    .line 16
    .line 17
    const-wide/16 v0, 0x1

    .line 18
    .line 19
    sub-long v7, p1, v0

    .line 20
    .line 21
    const-wide/16 v5, 0x0

    .line 22
    .line 23
    invoke-static/range {v3 .. v8}, LY/x;->j(JJJ)J

    .line 24
    .line 25
    .line 26
    move-result-wide p1

    .line 27
    return-wide p1
.end method

.method public g(LE/d;ILandroid/os/Bundle;)Z
    .locals 6

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x19

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    if-lt v0, v1, :cond_1

    .line 8
    .line 9
    and-int/2addr p2, v3

    .line 10
    if-eqz p2, :cond_1

    .line 11
    .line 12
    :try_start_0
    iget-object p2, p1, LE/d;->h:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p2, LI/g;

    .line 15
    .line 16
    invoke-interface {p2}, LI/g;->b()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    .line 18
    .line 19
    iget-object p2, p1, LE/d;->h:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast p2, LI/g;

    .line 22
    .line 23
    invoke-interface {p2}, LI/g;->i()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p2

    .line 27
    check-cast p2, Landroid/os/Parcelable;

    .line 28
    .line 29
    if-nez p3, :cond_0

    .line 30
    .line 31
    new-instance p3, Landroid/os/Bundle;

    .line 32
    .line 33
    invoke-direct {p3}, Landroid/os/Bundle;-><init>()V

    .line 34
    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_0
    new-instance v1, Landroid/os/Bundle;

    .line 38
    .line 39
    invoke-direct {v1, p3}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    .line 40
    .line 41
    .line 42
    move-object p3, v1

    .line 43
    :goto_0
    const-string v1, "androidx.core.view.extra.INPUT_CONTENT_INFO"

    .line 44
    .line 45
    invoke-virtual {p3, v1, p2}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 46
    .line 47
    .line 48
    goto :goto_1

    .line 49
    :catch_0
    move-exception p1

    .line 50
    const-string p2, "InputConnectionCompat"

    .line 51
    .line 52
    const-string p3, "Can\'t insert content from IME; requestPermission() failed"

    .line 53
    .line 54
    invoke-static {p2, p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 55
    .line 56
    .line 57
    goto :goto_3

    .line 58
    :cond_1
    :goto_1
    new-instance p2, Landroid/content/ClipData;

    .line 59
    .line 60
    iget-object v1, p1, LE/d;->h:Ljava/lang/Object;

    .line 61
    .line 62
    check-cast v1, LI/g;

    .line 63
    .line 64
    invoke-interface {v1}, LI/g;->f()Landroid/content/ClipDescription;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    new-instance v4, Landroid/content/ClipData$Item;

    .line 69
    .line 70
    iget-object p1, p1, LE/d;->h:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast p1, LI/g;

    .line 73
    .line 74
    invoke-interface {p1}, LI/g;->j()Landroid/net/Uri;

    .line 75
    .line 76
    .line 77
    move-result-object v5

    .line 78
    invoke-direct {v4, v5}, Landroid/content/ClipData$Item;-><init>(Landroid/net/Uri;)V

    .line 79
    .line 80
    .line 81
    invoke-direct {p2, v1, v4}, Landroid/content/ClipData;-><init>(Landroid/content/ClipDescription;Landroid/content/ClipData$Item;)V

    .line 82
    .line 83
    .line 84
    const/16 v1, 0x1f

    .line 85
    .line 86
    const/4 v4, 0x2

    .line 87
    if-lt v0, v1, :cond_2

    .line 88
    .line 89
    new-instance v0, LE/d;

    .line 90
    .line 91
    invoke-direct {v0, p2, v4}, LE/d;-><init>(Landroid/content/ClipData;I)V

    .line 92
    .line 93
    .line 94
    goto :goto_2

    .line 95
    :cond_2
    new-instance v0, LE/f;

    .line 96
    .line 97
    invoke-direct {v0}, LE/f;-><init>()V

    .line 98
    .line 99
    .line 100
    iput-object p2, v0, LE/f;->h:Landroid/content/ClipData;

    .line 101
    .line 102
    iput v4, v0, LE/f;->i:I

    .line 103
    .line 104
    :goto_2
    invoke-interface {p1}, LI/g;->e()Landroid/net/Uri;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    invoke-interface {v0, p1}, LE/e;->j(Landroid/net/Uri;)V

    .line 109
    .line 110
    .line 111
    invoke-interface {v0, p3}, LE/e;->i(Landroid/os/Bundle;)V

    .line 112
    .line 113
    .line 114
    invoke-interface {v0}, LE/e;->d()LE/i;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    iget-object p2, p0, LA0/a;->h:Ljava/lang/Object;

    .line 119
    .line 120
    check-cast p2, Ln/u;

    .line 121
    .line 122
    invoke-static {p2, p1}, LE/Y;->f(Landroid/view/View;LE/i;)LE/i;

    .line 123
    .line 124
    .line 125
    move-result-object p1

    .line 126
    if-nez p1, :cond_3

    .line 127
    .line 128
    const/4 v2, 0x1

    .line 129
    :cond_3
    :goto_3
    return v2
.end method
