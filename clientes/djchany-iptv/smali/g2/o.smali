.class public final Lg2/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lg2/i;


# instance fields
.field public final synthetic a:I

.field public final b:Lg2/i;

.field public final c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lg2/i;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p3, p0, Lg2/o;->a:I

    iput-object p1, p0, Lg2/o;->b:Lg2/i;

    iput-object p2, p0, Lg2/o;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 3

    .line 1
    iget v0, p0, Lg2/o;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-instance v0, LE/C;

    .line 7
    .line 8
    invoke-direct {v0, p0}, LE/C;-><init>(Lg2/o;)V

    .line 9
    .line 10
    .line 11
    return-object v0

    .line 12
    :pswitch_0
    iget-object v0, p0, Lg2/o;->b:Lg2/i;

    .line 13
    .line 14
    check-cast v0, Lg2/g;

    .line 15
    .line 16
    new-instance v1, Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 19
    .line 20
    .line 21
    new-instance v2, Lg2/f;

    .line 22
    .line 23
    invoke-direct {v2, v0}, Lg2/f;-><init>(Lg2/g;)V

    .line 24
    .line 25
    .line 26
    :goto_0
    invoke-virtual {v2}, Lg2/f;->hasNext()Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-eqz v0, :cond_0

    .line 31
    .line 32
    invoke-virtual {v2}, Lg2/f;->next()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    iget-object v0, p0, Lg2/o;->c:Ljava/lang/Object;

    .line 41
    .line 42
    check-cast v0, Ljava/util/Comparator;

    .line 43
    .line 44
    invoke-static {v1, v0}, LN1/n;->v0(Ljava/util/List;Ljava/util/Comparator;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    return-object v0

    .line 52
    nop

    .line 53
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
