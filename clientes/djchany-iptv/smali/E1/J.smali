.class public final synthetic LE1/J;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY1/p;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lcom/djchany/iptv/ui/LoginActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/djchany/iptv/ui/LoginActivity;I)V
    .locals 0

    .line 1
    iput p2, p0, LE1/J;->g:I

    iput-object p1, p0, LE1/J;->h:Lcom/djchany/iptv/ui/LoginActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 1
    sget-object v0, LM1/k;->a:LM1/k;

    .line 2
    .line 3
    iget-object v1, p0, LE1/J;->h:Lcom/djchany/iptv/ui/LoginActivity;

    .line 4
    .line 5
    const-string v2, "p"

    .line 6
    .line 7
    iget v3, p0, LE1/J;->g:I

    .line 8
    .line 9
    check-cast p1, LD1/s;

    .line 10
    .line 11
    check-cast p2, Ljava/lang/Integer;

    .line 12
    .line 13
    sget p2, Lcom/djchany/iptv/ui/LoginActivity;->O:I

    .line 14
    .line 15
    packed-switch v3, :pswitch_data_0

    .line 16
    .line 17
    .line 18
    invoke-static {p1, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    new-instance p2, Lh/h;

    .line 22
    .line 23
    invoke-direct {p2, v1}, Lh/h;-><init>(Landroid/content/Context;)V

    .line 24
    .line 25
    .line 26
    new-instance v2, Ljava/lang/StringBuilder;

    .line 27
    .line 28
    const-string v3, "\u00bfBorrar la lista \""

    .line 29
    .line 30
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    iget-object v3, p1, LD1/s;->a:Ljava/lang/String;

    .line 34
    .line 35
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    const-string v3, "\"?"

    .line 39
    .line 40
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    invoke-virtual {p2, v2}, Lh/h;->setTitle(Ljava/lang/CharSequence;)Lh/h;

    .line 48
    .line 49
    .line 50
    move-result-object p2

    .line 51
    new-instance v2, LE1/K;

    .line 52
    .line 53
    const/4 v3, 0x0

    .line 54
    invoke-direct {v2, p1, v3, v1}, LE1/K;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    iget-object p1, p2, Lh/h;->a:Lh/d;

    .line 58
    .line 59
    const-string v1, "Borrar"

    .line 60
    .line 61
    iput-object v1, p1, Lh/d;->g:Ljava/lang/CharSequence;

    .line 62
    .line 63
    iput-object v2, p1, Lh/d;->h:Landroid/content/DialogInterface$OnClickListener;

    .line 64
    .line 65
    const-string v1, "Cancelar"

    .line 66
    .line 67
    iput-object v1, p1, Lh/d;->i:Ljava/lang/CharSequence;

    .line 68
    .line 69
    const/4 v1, 0x0

    .line 70
    iput-object v1, p1, Lh/d;->j:Landroid/content/DialogInterface$OnClickListener;

    .line 71
    .line 72
    invoke-virtual {p2}, Lh/h;->a()Lh/i;

    .line 73
    .line 74
    .line 75
    return-object v0

    .line 76
    :pswitch_0
    invoke-static {p1, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    invoke-virtual {v1, p1}, Lcom/djchany/iptv/ui/LoginActivity;->n(LD1/s;)V

    .line 80
    .line 81
    .line 82
    return-object v0

    .line 83
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
