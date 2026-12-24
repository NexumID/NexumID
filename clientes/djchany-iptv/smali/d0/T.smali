.class public final synthetic Ld0/T;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:Ld0/W;

.field public final synthetic i:Landroid/util/Pair;

.field public final synthetic j:Ln0/w;


# direct methods
.method public synthetic constructor <init>(Ld0/W;Landroid/util/Pair;Ln0/w;I)V
    .locals 0

    .line 1
    iput p4, p0, Ld0/T;->g:I

    iput-object p1, p0, Ld0/T;->h:Ld0/W;

    iput-object p2, p0, Ld0/T;->i:Landroid/util/Pair;

    iput-object p3, p0, Ld0/T;->j:Ln0/w;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget v0, p0, Ld0/T;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Ld0/T;->h:Ld0/W;

    .line 7
    .line 8
    iget-object v0, v0, Ld0/W;->h:Ld0/Z;

    .line 9
    .line 10
    iget-object v0, v0, Ld0/Z;->h:Le0/e;

    .line 11
    .line 12
    iget-object v1, p0, Ld0/T;->i:Landroid/util/Pair;

    .line 13
    .line 14
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v2, Ljava/lang/Integer;

    .line 17
    .line 18
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v1, Ln0/A;

    .line 25
    .line 26
    iget-object v3, p0, Ld0/T;->j:Ln0/w;

    .line 27
    .line 28
    invoke-virtual {v0, v2, v1, v3}, Le0/e;->C(ILn0/A;Ln0/w;)V

    .line 29
    .line 30
    .line 31
    return-void

    .line 32
    :pswitch_0
    iget-object v0, p0, Ld0/T;->h:Ld0/W;

    .line 33
    .line 34
    iget-object v0, v0, Ld0/W;->h:Ld0/Z;

    .line 35
    .line 36
    iget-object v0, v0, Ld0/Z;->h:Le0/e;

    .line 37
    .line 38
    iget-object v1, p0, Ld0/T;->i:Landroid/util/Pair;

    .line 39
    .line 40
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 41
    .line 42
    check-cast v2, Ljava/lang/Integer;

    .line 43
    .line 44
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 45
    .line 46
    .line 47
    move-result v2

    .line 48
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast v1, Ln0/A;

    .line 51
    .line 52
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 53
    .line 54
    .line 55
    iget-object v3, p0, Ld0/T;->j:Ln0/w;

    .line 56
    .line 57
    invoke-virtual {v0, v2, v1, v3}, Le0/e;->z(ILn0/A;Ln0/w;)V

    .line 58
    .line 59
    .line 60
    return-void

    .line 61
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
