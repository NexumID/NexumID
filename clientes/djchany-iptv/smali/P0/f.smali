.class public final LP0/f;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LP0/c;
.implements La0/g;


# instance fields
.field public final g:I

.field public final h:I

.field public final i:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 2

    packed-switch p1, :pswitch_data_0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    new-instance p1, LB/c;

    const/4 v0, 0x6

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, LB/c;-><init>(IB)V

    iput-object p1, p0, LP0/f;->i:Ljava/lang/Object;

    const/16 p1, 0x1f40

    .line 3
    iput p1, p0, LP0/f;->g:I

    .line 4
    iput p1, p0, LP0/f;->h:I

    return-void

    .line 5
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x100

    .line 6
    new-array p1, p1, [LP0/f;

    iput-object p1, p0, LP0/f;->i:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 7
    iput p1, p0, LP0/f;->g:I

    .line 8
    iput p1, p0, LP0/f;->h:I

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(II)V
    .locals 1

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 10
    iput-object v0, p0, LP0/f;->i:Ljava/lang/Object;

    .line 11
    iput p1, p0, LP0/f;->g:I

    and-int/lit8 p1, p2, 0x7

    if-nez p1, :cond_0

    const/16 p1, 0x8

    .line 12
    :cond_0
    iput p1, p0, LP0/f;->h:I

    return-void
.end method

.method public constructor <init>(IILandroid/util/SparseArray;)V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    iput p1, p0, LP0/f;->g:I

    .line 15
    iput p2, p0, LP0/f;->h:I

    .line 16
    iput-object p3, p0, LP0/f;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(LZ/c;LV/o;)V
    .locals 3

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iget-object p1, p1, LZ/c;->i:LY/q;

    iput-object p1, p0, LP0/f;->i:Ljava/lang/Object;

    const/16 v0, 0xc

    .line 19
    invoke-virtual {p1, v0}, LY/q;->G(I)V

    .line 20
    invoke-virtual {p1}, LY/q;->y()I

    move-result v0

    .line 21
    iget-object v1, p2, LV/o;->n:Ljava/lang/String;

    const-string v2, "audio/raw"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 22
    iget v1, p2, LV/o;->E:I

    iget p2, p2, LV/o;->C:I

    invoke-static {v1, p2}, LY/x;->x(II)I

    move-result p2

    if-eqz v0, :cond_0

    .line 23
    rem-int v1, v0, p2

    if-eqz v1, :cond_1

    .line 24
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Audio sample size mismatch. stsd sample size: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", stsz sample size: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "BoxParsers"

    invoke-static {v1, v0}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    move v0, p2

    :cond_1
    if-nez v0, :cond_2

    const/4 v0, -0x1

    .line 25
    :cond_2
    iput v0, p0, LP0/f;->g:I

    .line 26
    invoke-virtual {p1}, LY/q;->y()I

    move-result p1

    iput p1, p0, LP0/f;->h:I

    return-void
.end method


# virtual methods
.method public a()I
    .locals 1

    .line 1
    iget v0, p0, LP0/f;->g:I

    .line 2
    .line 3
    return v0
.end method

.method public b()I
    .locals 1

    .line 1
    iget v0, p0, LP0/f;->h:I

    .line 2
    .line 3
    return v0
.end method

.method public c()I
    .locals 2

    .line 1
    const/4 v0, -0x1

    .line 2
    iget v1, p0, LP0/f;->g:I

    .line 3
    .line 4
    if-ne v1, v0, :cond_0

    .line 5
    .line 6
    iget-object v0, p0, LP0/f;->i:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, LY/q;

    .line 9
    .line 10
    invoke-virtual {v0}, LY/q;->y()I

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    :cond_0
    return v1
.end method

.method public n()La0/h;
    .locals 4

    .line 1
    new-instance v0, La0/o;

    .line 2
    .line 3
    iget v1, p0, LP0/f;->g:I

    .line 4
    .line 5
    iget v2, p0, LP0/f;->h:I

    .line 6
    .line 7
    iget-object v3, p0, LP0/f;->i:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v3, LB/c;

    .line 10
    .line 11
    invoke-direct {v0, v1, v2, v3}, La0/o;-><init>(IILB/c;)V

    .line 12
    .line 13
    .line 14
    return-object v0
.end method
