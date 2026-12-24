.class public abstract LQ0/i;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LQ0/e;

.field public b:Lv0/F;

.field public c:Lv0/p;

.field public d:LQ0/g;

.field public e:J

.field public f:J

.field public g:J

.field public h:I

.field public i:I

.field public j:LB/c;

.field public k:J

.field public l:Z

.field public m:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, LQ0/e;

    .line 5
    .line 6
    invoke-direct {v0}, LQ0/e;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, LQ0/i;->a:LQ0/e;

    .line 10
    .line 11
    new-instance v0, LB/c;

    .line 12
    .line 13
    const/4 v1, 0x4

    .line 14
    const/4 v2, 0x0

    .line 15
    invoke-direct {v0, v2, v1}, LB/c;-><init>(CI)V

    .line 16
    .line 17
    .line 18
    iput-object v0, p0, LQ0/i;->j:LB/c;

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public a(J)V
    .locals 0

    .line 1
    iput-wide p1, p0, LQ0/i;->g:J

    .line 2
    .line 3
    return-void
.end method

.method public abstract b(LY/q;)J
.end method

.method public abstract c(LY/q;JLB/c;)Z
.end method

.method public d(Z)V
    .locals 4

    .line 1
    const-wide/16 v0, 0x0

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    new-instance p1, LB/c;

    .line 6
    .line 7
    const/4 v2, 0x4

    .line 8
    const/4 v3, 0x0

    .line 9
    invoke-direct {p1, v3, v2}, LB/c;-><init>(CI)V

    .line 10
    .line 11
    .line 12
    iput-object p1, p0, LQ0/i;->j:LB/c;

    .line 13
    .line 14
    iput-wide v0, p0, LQ0/i;->f:J

    .line 15
    .line 16
    const/4 p1, 0x0

    .line 17
    iput p1, p0, LQ0/i;->h:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const/4 p1, 0x1

    .line 21
    iput p1, p0, LQ0/i;->h:I

    .line 22
    .line 23
    :goto_0
    const-wide/16 v2, -0x1

    .line 24
    .line 25
    iput-wide v2, p0, LQ0/i;->e:J

    .line 26
    .line 27
    iput-wide v0, p0, LQ0/i;->g:J

    .line 28
    .line 29
    return-void
.end method
