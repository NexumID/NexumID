.class public final Lq2/w;
.super Lo1/n;
.source "SourceFile"


# instance fields
.field public final synthetic g:I

.field public final h:J

.field public final i:Ljava/lang/Object;

.field public final j:LD2/j;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;JLD2/j;I)V
    .locals 0

    .line 1
    iput p5, p0, Lq2/w;->g:I

    iput-object p1, p0, Lq2/w;->i:Ljava/lang/Object;

    iput-wide p2, p0, Lq2/w;->h:J

    iput-object p4, p0, Lq2/w;->j:LD2/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()J
    .locals 2

    .line 1
    iget v0, p0, Lq2/w;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-wide v0, p0, Lq2/w;->h:J

    .line 7
    .line 8
    return-wide v0

    .line 9
    :pswitch_0
    iget-wide v0, p0, Lq2/w;->h:J

    .line 10
    .line 11
    return-wide v0

    .line 12
    nop

    .line 13
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c()Lq2/p;
    .locals 3

    .line 1
    iget-object v0, p0, Lq2/w;->i:Ljava/lang/Object;

    .line 2
    .line 3
    iget v1, p0, Lq2/w;->g:I

    .line 4
    .line 5
    packed-switch v1, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    check-cast v0, Ljava/lang/String;

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    sget-object v2, Lq2/p;->c:Ljava/util/regex/Pattern;

    .line 14
    .line 15
    :try_start_0
    invoke-static {v0}, Lk0/p;->n(Ljava/lang/String;)Lq2/p;

    .line 16
    .line 17
    .line 18
    move-result-object v1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 19
    :catch_0
    :cond_0
    return-object v1

    .line 20
    :pswitch_0
    check-cast v0, Lq2/p;

    .line 21
    .line 22
    return-object v0

    .line 23
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final f()LD2/j;
    .locals 1

    .line 1
    iget v0, p0, Lq2/w;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lq2/w;->j:LD2/j;

    .line 7
    .line 8
    check-cast v0, LD2/B;

    .line 9
    .line 10
    return-object v0

    .line 11
    :pswitch_0
    iget-object v0, p0, Lq2/w;->j:LD2/j;

    .line 12
    .line 13
    check-cast v0, LD2/h;

    .line 14
    .line 15
    return-object v0

    .line 16
    nop

    .line 17
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
