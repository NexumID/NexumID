.class public final La0/j;
.super Ljava/io/InputStream;
.source "SourceFile"


# instance fields
.field public final g:La0/h;

.field public final h:La0/k;

.field public final i:[B

.field public j:Z

.field public k:Z


# direct methods
.method public constructor <init>(La0/h;La0/k;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, La0/j;->j:Z

    .line 6
    .line 7
    iput-boolean v0, p0, La0/j;->k:Z

    .line 8
    .line 9
    iput-object p1, p0, La0/j;->g:La0/h;

    .line 10
    .line 11
    iput-object p2, p0, La0/j;->h:La0/k;

    .line 12
    .line 13
    const/4 p1, 0x1

    .line 14
    new-array p1, p1, [B

    .line 15
    .line 16
    iput-object p1, p0, La0/j;->i:[B

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 1
    iget-boolean v0, p0, La0/j;->j:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, La0/j;->g:La0/h;

    .line 6
    .line 7
    iget-object v1, p0, La0/j;->h:La0/k;

    .line 8
    .line 9
    invoke-interface {v0, v1}, La0/h;->i(La0/k;)J

    .line 10
    .line 11
    .line 12
    const/4 v0, 0x1

    .line 13
    iput-boolean v0, p0, La0/j;->j:Z

    .line 14
    .line 15
    :cond_0
    return-void
.end method

.method public final close()V
    .locals 1

    .line 1
    iget-boolean v0, p0, La0/j;->k:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, La0/j;->g:La0/h;

    .line 6
    .line 7
    invoke-interface {v0}, La0/h;->close()V

    .line 8
    .line 9
    .line 10
    const/4 v0, 0x1

    .line 11
    iput-boolean v0, p0, La0/j;->k:Z

    .line 12
    .line 13
    :cond_0
    return-void
.end method

.method public final read()I
    .locals 4

    .line 1
    iget-object v0, p0, La0/j;->i:[B

    array-length v1, v0

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, La0/j;->read([BII)I

    move-result v1

    const/4 v3, -0x1

    if-ne v1, v3, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    aget-byte v0, v0, v2

    and-int/lit16 v3, v0, 0xff

    :goto_0
    return v3
.end method

.method public final read([B)I
    .locals 2

    .line 3
    array-length v0, p1

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v1, v0}, La0/j;->read([BII)I

    move-result p1

    return p1
.end method

.method public final read([BII)I
    .locals 1

    .line 4
    iget-boolean v0, p0, La0/j;->k:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, LY/l;->i(Z)V

    .line 5
    invoke-virtual {p0}, La0/j;->a()V

    .line 6
    iget-object v0, p0, La0/j;->g:La0/h;

    invoke-interface {v0, p1, p2, p3}, LV/g;->m([BII)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_0

    return p2

    :cond_0
    return p1
.end method
