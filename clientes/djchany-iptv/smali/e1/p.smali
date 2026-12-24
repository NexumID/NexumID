.class public final synthetic Le1/p;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic g:Le1/f;

.field public final synthetic h:LV/N;

.field public final synthetic i:LV/U;

.field public final synthetic j:Le1/o;


# direct methods
.method public synthetic constructor <init>(Le1/f;LV/N;LV/U;Le1/o;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le1/p;->g:Le1/f;

    iput-object p2, p0, Le1/p;->h:LV/N;

    iput-object p3, p0, Le1/p;->i:LV/U;

    iput-object p4, p0, Le1/p;->j:Le1/o;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 1
    iget-object p1, p0, Le1/p;->g:Le1/f;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Le1/p;->h:LV/N;

    .line 7
    .line 8
    check-cast v0, LB0/e;

    .line 9
    .line 10
    const/16 v1, 0x1d

    .line 11
    .line 12
    invoke-virtual {v0, v1}, LB0/e;->e(I)Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-nez v1, :cond_0

    .line 17
    .line 18
    goto :goto_1

    .line 19
    :cond_0
    check-cast v0, Ld0/D;

    .line 20
    .line 21
    invoke-virtual {v0}, Ld0/D;->I()Lq0/j;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    new-instance v2, Lq0/i;

    .line 29
    .line 30
    invoke-direct {v2, v1}, Lq0/i;-><init>(Lq0/j;)V

    .line 31
    .line 32
    .line 33
    new-instance v1, LV/V;

    .line 34
    .line 35
    iget-object v3, p0, Le1/p;->j:Le1/o;

    .line 36
    .line 37
    iget v4, v3, Le1/o;->b:I

    .line 38
    .line 39
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 40
    .line 41
    .line 42
    move-result-object v4

    .line 43
    invoke-static {v4}, LG1/G;->o(Ljava/lang/Object;)LG1/Y;

    .line 44
    .line 45
    .line 46
    move-result-object v4

    .line 47
    iget-object v5, p0, Le1/p;->i:LV/U;

    .line 48
    .line 49
    invoke-direct {v1, v5, v4}, LV/V;-><init>(LV/U;Ljava/util/List;)V

    .line 50
    .line 51
    .line 52
    iget-object v4, v1, LV/V;->a:LV/U;

    .line 53
    .line 54
    iget v5, v4, LV/U;->c:I

    .line 55
    .line 56
    invoke-virtual {v2, v5}, LV/X;->a(I)V

    .line 57
    .line 58
    .line 59
    iget-object v5, v2, LV/X;->q:Ljava/util/HashMap;

    .line 60
    .line 61
    invoke-virtual {v5, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    iget-object v1, v3, Le1/o;->a:LV/Z;

    .line 65
    .line 66
    iget-object v1, v1, LV/Z;->b:LV/U;

    .line 67
    .line 68
    iget v1, v1, LV/U;->c:I

    .line 69
    .line 70
    invoke-virtual {v2, v1}, Lq0/i;->f(I)V

    .line 71
    .line 72
    .line 73
    new-instance v1, Lq0/j;

    .line 74
    .line 75
    invoke-direct {v1, v2}, Lq0/j;-><init>(Lq0/i;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0, v1}, Ld0/D;->W(LV/Y;)V

    .line 79
    .line 80
    .line 81
    iget-object v0, v3, Le1/o;->c:Ljava/lang/String;

    .line 82
    .line 83
    iget v1, p1, Le1/f;->e:I

    .line 84
    .line 85
    packed-switch v1, :pswitch_data_0

    .line 86
    .line 87
    .line 88
    goto :goto_0

    .line 89
    :pswitch_0
    iget-object v1, p1, Le1/f;->f:Le1/r;

    .line 90
    .line 91
    iget-object v1, v1, Le1/r;->l:Le1/m;

    .line 92
    .line 93
    iget-object v1, v1, Le1/m;->d:[Ljava/lang/String;

    .line 94
    .line 95
    const/4 v2, 0x1

    .line 96
    aput-object v0, v1, v2

    .line 97
    .line 98
    :goto_0
    iget-object p1, p1, Le1/f;->d:Le1/r;

    .line 99
    .line 100
    iget-object p1, p1, Le1/r;->q:Landroid/widget/PopupWindow;

    .line 101
    .line 102
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 103
    .line 104
    .line 105
    :goto_1
    return-void

    .line 106
    nop

    .line 107
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
