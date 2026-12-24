.class public final synthetic Ln0/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LF1/i;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:LB/c;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;LB/c;I)V
    .locals 0

    .line 1
    iput p3, p0, Ln0/n;->g:I

    iput-object p1, p0, Ln0/n;->h:Ljava/lang/Object;

    iput-object p2, p0, Ln0/n;->i:LB/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 3

    .line 1
    iget v0, p0, Ln0/n;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-instance v0, Ln0/S;

    .line 7
    .line 8
    iget-object v1, p0, Ln0/n;->h:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, Lf0/t;

    .line 11
    .line 12
    iget-object v1, v1, Lf0/t;->b:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v1, Lv0/l;

    .line 15
    .line 16
    iget-object v2, p0, Ln0/n;->i:LB/c;

    .line 17
    .line 18
    invoke-direct {v0, v2, v1}, Ln0/S;-><init>(LB/c;Lv0/l;)V

    .line 19
    .line 20
    .line 21
    return-object v0

    .line 22
    :pswitch_0
    iget-object v0, p0, Ln0/n;->h:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v0, Ljava/lang/Class;

    .line 25
    .line 26
    iget-object v1, p0, Ln0/n;->i:LB/c;

    .line 27
    .line 28
    invoke-static {v0, v1}, Ln0/o;->d(Ljava/lang/Class;LB/c;)Ln0/z;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    return-object v0

    .line 33
    :pswitch_1
    iget-object v0, p0, Ln0/n;->h:Ljava/lang/Object;

    .line 34
    .line 35
    check-cast v0, Ljava/lang/Class;

    .line 36
    .line 37
    iget-object v1, p0, Ln0/n;->i:LB/c;

    .line 38
    .line 39
    invoke-static {v0, v1}, Ln0/o;->d(Ljava/lang/Class;LB/c;)Ln0/z;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    return-object v0

    .line 44
    :pswitch_2
    iget-object v0, p0, Ln0/n;->h:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast v0, Ljava/lang/Class;

    .line 47
    .line 48
    iget-object v1, p0, Ln0/n;->i:LB/c;

    .line 49
    .line 50
    invoke-static {v0, v1}, Ln0/o;->d(Ljava/lang/Class;LB/c;)Ln0/z;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    return-object v0

    .line 55
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
