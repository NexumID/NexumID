.class public final synthetic LE1/e0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public final synthetic g:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, LE1/e0;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, LE1/e0;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    check-cast p1, Lm2/v;

    .line 7
    .line 8
    check-cast p2, LQ1/g;

    .line 9
    .line 10
    return-object p1

    .line 11
    :pswitch_0
    invoke-static {p1}, LR/y;->a(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    check-cast p2, LQ1/g;

    .line 15
    .line 16
    const/4 p1, 0x0

    .line 17
    return-object p1

    .line 18
    :pswitch_1
    check-cast p2, LQ1/g;

    .line 19
    .line 20
    return-object p1

    .line 21
    :pswitch_2
    check-cast p1, LQ1/i;

    .line 22
    .line 23
    check-cast p2, LQ1/g;

    .line 24
    .line 25
    invoke-interface {p1, p2}, LQ1/i;->k(LQ1/i;)LQ1/i;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    return-object p1

    .line 30
    :pswitch_3
    check-cast p1, LQ1/i;

    .line 31
    .line 32
    check-cast p2, LQ1/g;

    .line 33
    .line 34
    invoke-interface {p1, p2}, LQ1/i;->k(LQ1/i;)LQ1/i;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    return-object p1

    .line 39
    :pswitch_4
    check-cast p1, Ljava/lang/Boolean;

    .line 40
    .line 41
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    .line 43
    .line 44
    check-cast p2, LQ1/g;

    .line 45
    .line 46
    return-object p1

    .line 47
    :pswitch_5
    check-cast p1, LE1/i0;

    .line 48
    .line 49
    check-cast p2, Ljava/lang/Integer;

    .line 50
    .line 51
    sget p2, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 52
    .line 53
    const-string p2, "r"

    .line 54
    .line 55
    invoke-static {p1, p2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    iget-object p1, p1, LE1/i0;->c:LY1/a;

    .line 59
    .line 60
    invoke-interface {p1}, LY1/a;->a()Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    sget-object p1, LM1/k;->a:LM1/k;

    .line 64
    .line 65
    return-object p1

    .line 66
    nop

    .line 67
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
