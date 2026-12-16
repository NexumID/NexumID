.class public final synthetic Ln0/C;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY/c;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Lg0/d;

.field public final synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ln0/w;


# direct methods
.method public synthetic constructor <init>(Lg0/d;Ljava/lang/Object;Ln0/w;I)V
    .locals 0

    .line 1
    iput p4, p0, Ln0/C;->g:I

    iput-object p1, p0, Ln0/C;->h:Lg0/d;

    iput-object p2, p0, Ln0/C;->i:Ljava/lang/Object;

    iput-object p3, p0, Ln0/C;->j:Ln0/w;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 4

    .line 1
    iget v0, p0, Ln0/C;->g:I

    .line 2
    .line 3
    check-cast p1, Ln0/F;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Ln0/C;->h:Lg0/d;

    .line 9
    .line 10
    iget v0, v0, Lg0/d;->a:I

    .line 11
    .line 12
    iget-object v1, p0, Ln0/C;->j:Ln0/w;

    .line 13
    .line 14
    iget-object v2, p0, Ln0/C;->i:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v2, Ln0/A;

    .line 17
    .line 18
    invoke-interface {p1, v0, v2, v1}, Ln0/F;->z(ILn0/A;Ln0/w;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :pswitch_0
    iget-object v0, p0, Ln0/C;->h:Lg0/d;

    .line 23
    .line 24
    iget v1, v0, Lg0/d;->a:I

    .line 25
    .line 26
    iget-object v2, p0, Ln0/C;->i:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v2, Ln0/r;

    .line 29
    .line 30
    iget-object v3, p0, Ln0/C;->j:Ln0/w;

    .line 31
    .line 32
    iget-object v0, v0, Lg0/d;->b:Ln0/A;

    .line 33
    .line 34
    invoke-interface {p1, v1, v0, v2, v3}, Ln0/F;->g(ILn0/A;Ln0/r;Ln0/w;)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :pswitch_1
    iget-object v0, p0, Ln0/C;->h:Lg0/d;

    .line 39
    .line 40
    iget v1, v0, Lg0/d;->a:I

    .line 41
    .line 42
    iget-object v2, p0, Ln0/C;->i:Ljava/lang/Object;

    .line 43
    .line 44
    check-cast v2, Ln0/r;

    .line 45
    .line 46
    iget-object v3, p0, Ln0/C;->j:Ln0/w;

    .line 47
    .line 48
    iget-object v0, v0, Lg0/d;->b:Ln0/A;

    .line 49
    .line 50
    invoke-interface {p1, v1, v0, v2, v3}, Ln0/F;->D(ILn0/A;Ln0/r;Ln0/w;)V

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :pswitch_2
    iget-object v0, p0, Ln0/C;->h:Lg0/d;

    .line 55
    .line 56
    iget v1, v0, Lg0/d;->a:I

    .line 57
    .line 58
    iget-object v2, p0, Ln0/C;->i:Ljava/lang/Object;

    .line 59
    .line 60
    check-cast v2, Ln0/r;

    .line 61
    .line 62
    iget-object v3, p0, Ln0/C;->j:Ln0/w;

    .line 63
    .line 64
    iget-object v0, v0, Lg0/d;->b:Ln0/A;

    .line 65
    .line 66
    invoke-interface {p1, v1, v0, v2, v3}, Ln0/F;->x(ILn0/A;Ln0/r;Ln0/w;)V

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    nop

    .line 71
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
