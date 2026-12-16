.class public final synthetic Ld0/v;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY/h;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    iput v0, p0, Ld0/v;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ld0/v;->h:I

    return-void
.end method

.method public synthetic constructor <init>(Le0/a;ILV/M;LV/M;)V
    .locals 0

    .line 2
    const/4 p1, 0x1

    iput p1, p0, Ld0/v;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Ld0/v;->h:I

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)V
    .locals 2

    .line 1
    iget v0, p0, Ld0/v;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    check-cast p1, Le0/j;

    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    iget v0, p0, Ld0/v;->h:I

    .line 12
    .line 13
    const/4 v1, 0x1

    .line 14
    if-ne v0, v1, :cond_0

    .line 15
    .line 16
    iput-boolean v1, p1, Le0/j;->u:Z

    .line 17
    .line 18
    :cond_0
    iput v0, p1, Le0/j;->k:I

    .line 19
    .line 20
    return-void

    .line 21
    :pswitch_0
    check-cast p1, LV/L;

    .line 22
    .line 23
    iget v0, p0, Ld0/v;->h:I

    .line 24
    .line 25
    invoke-interface {p1, v0}, LV/L;->j(I)V

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
