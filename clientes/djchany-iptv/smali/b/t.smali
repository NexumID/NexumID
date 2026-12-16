.class public final Lb/t;
.super LZ1/h;
.source "SourceFile"

# interfaces
.implements LY1/a;


# instance fields
.field public final synthetic h:I

.field public final synthetic i:Lb/B;


# direct methods
.method public synthetic constructor <init>(Lb/B;I)V
    .locals 0

    .line 1
    iput p2, p0, Lb/t;->h:I

    iput-object p1, p0, Lb/t;->i:Lb/B;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, LZ1/h;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lb/t;->h:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lb/t;->i:Lb/B;

    .line 7
    .line 8
    invoke-virtual {v0}, Lb/B;->c()V

    .line 9
    .line 10
    .line 11
    sget-object v0, LM1/k;->a:LM1/k;

    .line 12
    .line 13
    return-object v0

    .line 14
    :pswitch_0
    iget-object v0, p0, Lb/t;->i:Lb/B;

    .line 15
    .line 16
    invoke-virtual {v0}, Lb/B;->b()V

    .line 17
    .line 18
    .line 19
    sget-object v0, LM1/k;->a:LM1/k;

    .line 20
    .line 21
    return-object v0

    .line 22
    :pswitch_1
    iget-object v0, p0, Lb/t;->i:Lb/B;

    .line 23
    .line 24
    invoke-virtual {v0}, Lb/B;->c()V

    .line 25
    .line 26
    .line 27
    sget-object v0, LM1/k;->a:LM1/k;

    .line 28
    .line 29
    return-object v0

    .line 30
    nop

    .line 31
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
