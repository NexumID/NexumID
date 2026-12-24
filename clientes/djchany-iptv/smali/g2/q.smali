.class public final Lg2/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lg2/i;
.implements Lg2/d;


# instance fields
.field public final a:Lg2/i;


# direct methods
.method public constructor <init>(Lg2/i;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lg2/q;->a:Lg2/i;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a(I)Lg2/i;
    .locals 3

    .line 1
    const/16 v0, 0x3c

    .line 2
    .line 3
    if-lt p1, v0, :cond_0

    .line 4
    .line 5
    sget-object p1, Lg2/e;->a:Lg2/e;

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    new-instance v1, Lg2/p;

    .line 9
    .line 10
    iget-object v2, p0, Lg2/q;->a:Lg2/i;

    .line 11
    .line 12
    invoke-direct {v1, v2, p1, v0}, Lg2/p;-><init>(Lg2/i;II)V

    .line 13
    .line 14
    .line 15
    move-object p1, v1

    .line 16
    :goto_0
    return-object p1
.end method

.method public final b()Lg2/i;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 1

    .line 1
    new-instance v0, Lg2/b;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lg2/b;-><init>(Lg2/q;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method
