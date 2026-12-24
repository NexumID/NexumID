.class public final Lg2/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lg2/i;
.implements Lg2/d;


# instance fields
.field public final a:Lg2/i;

.field public final b:I


# direct methods
.method public constructor <init>(Lg2/i;I)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lg2/c;->a:Lg2/i;

    .line 5
    .line 6
    iput p2, p0, Lg2/c;->b:I

    .line 7
    .line 8
    if-ltz p2, :cond_0

    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v0, "count must be non-negative, but was "

    .line 14
    .line 15
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    const/16 p2, 0x2e

    .line 22
    .line 23
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 31
    .line 32
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    throw p2
.end method


# virtual methods
.method public final a(I)Lg2/i;
    .locals 2

    .line 1
    iget v0, p0, Lg2/c;->b:I

    .line 2
    .line 3
    add-int/2addr v0, p1

    .line 4
    if-gez v0, :cond_0

    .line 5
    .line 6
    new-instance v0, Lg2/c;

    .line 7
    .line 8
    invoke-direct {v0, p0, p1}, Lg2/c;-><init>(Lg2/i;I)V

    .line 9
    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    new-instance p1, Lg2/c;

    .line 13
    .line 14
    iget-object v1, p0, Lg2/c;->a:Lg2/i;

    .line 15
    .line 16
    invoke-direct {p1, v1, v0}, Lg2/c;-><init>(Lg2/i;I)V

    .line 17
    .line 18
    .line 19
    move-object v0, p1

    .line 20
    :goto_0
    return-object v0
.end method

.method public final b()Lg2/i;
    .locals 4

    .line 1
    iget v0, p0, Lg2/c;->b:I

    .line 2
    .line 3
    add-int/lit8 v1, v0, 0x3c

    .line 4
    .line 5
    if-gez v1, :cond_0

    .line 6
    .line 7
    new-instance v0, Lg2/q;

    .line 8
    .line 9
    invoke-direct {v0, p0}, Lg2/q;-><init>(Lg2/i;)V

    .line 10
    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    new-instance v2, Lg2/p;

    .line 14
    .line 15
    iget-object v3, p0, Lg2/c;->a:Lg2/i;

    .line 16
    .line 17
    invoke-direct {v2, v3, v0, v1}, Lg2/p;-><init>(Lg2/i;II)V

    .line 18
    .line 19
    .line 20
    move-object v0, v2

    .line 21
    :goto_0
    return-object v0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 1

    .line 1
    new-instance v0, Lg2/b;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Lg2/b;-><init>(Lg2/c;)V

    .line 4
    .line 5
    .line 6
    return-object v0
.end method
