.class public final Ld0/e0;
.super Ln0/p;
.source "SourceFile"


# instance fields
.field public final synthetic c:I

.field public final d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(LV/T;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Ld0/e0;->c:I

    .line 3
    invoke-direct {p0, p1}, Ln0/p;-><init>(LV/T;)V

    .line 4
    new-instance p1, LV/S;

    invoke-direct {p1}, LV/S;-><init>()V

    iput-object p1, p0, Ld0/e0;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(LV/T;LV/z;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Ld0/e0;->c:I

    .line 1
    invoke-direct {p0, p1}, Ln0/p;-><init>(LV/T;)V

    .line 2
    iput-object p2, p0, Ld0/e0;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public f(ILV/Q;Z)LV/Q;
    .locals 11

    .line 1
    iget v0, p0, Ld0/e0;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0, p1, p2, p3}, Ln0/p;->f(ILV/Q;Z)LV/Q;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    return-object p1

    .line 11
    :pswitch_0
    iget-object v0, p0, Ln0/p;->b:LV/T;

    .line 12
    .line 13
    invoke-virtual {v0, p1, p2, p3}, LV/T;->f(ILV/Q;Z)LV/Q;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    iget p3, p1, LV/Q;->c:I

    .line 18
    .line 19
    iget-object v1, p0, Ld0/e0;->d:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v1, LV/S;

    .line 22
    .line 23
    const-wide/16 v2, 0x0

    .line 24
    .line 25
    invoke-virtual {v0, p3, v1, v2, v3}, LV/T;->m(ILV/S;J)LV/S;

    .line 26
    .line 27
    .line 28
    move-result-object p3

    .line 29
    invoke-virtual {p3}, LV/S;->a()Z

    .line 30
    .line 31
    .line 32
    move-result p3

    .line 33
    if-eqz p3, :cond_0

    .line 34
    .line 35
    iget-object v2, p2, LV/Q;->a:Ljava/lang/Integer;

    .line 36
    .line 37
    iget-object v3, p2, LV/Q;->b:Ljava/lang/Object;

    .line 38
    .line 39
    iget v4, p2, LV/Q;->c:I

    .line 40
    .line 41
    iget-wide v5, p2, LV/Q;->d:J

    .line 42
    .line 43
    iget-wide v7, p2, LV/Q;->e:J

    .line 44
    .line 45
    sget-object v9, LV/b;->c:LV/b;

    .line 46
    .line 47
    const/4 v10, 0x1

    .line 48
    move-object v1, p1

    .line 49
    invoke-virtual/range {v1 .. v10}, LV/Q;->h(Ljava/lang/Integer;Ljava/lang/Object;IJJLV/b;Z)V

    .line 50
    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_0
    const/4 p2, 0x1

    .line 54
    iput-boolean p2, p1, LV/Q;->f:Z

    .line 55
    .line 56
    :goto_0
    return-object p1

    .line 57
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public m(ILV/S;J)LV/S;
    .locals 1

    .line 1
    iget v0, p0, Ld0/e0;->c:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0, p1, p2, p3, p4}, Ln0/p;->m(ILV/S;J)LV/S;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    return-object p1

    .line 11
    :pswitch_0
    invoke-super {p0, p1, p2, p3, p4}, Ln0/p;->m(ILV/S;J)LV/S;

    .line 12
    .line 13
    .line 14
    iget-object p1, p0, Ld0/e0;->d:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p1, LV/z;

    .line 17
    .line 18
    iput-object p1, p2, LV/S;->c:LV/z;

    .line 19
    .line 20
    iget-object p1, p1, LV/z;->b:LV/w;

    .line 21
    .line 22
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    return-object p2

    .line 26
    nop

    .line 27
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
