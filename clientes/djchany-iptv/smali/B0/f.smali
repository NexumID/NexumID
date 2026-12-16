.class public final LB0/f;
.super LB0/e;
.source "SourceFile"


# instance fields
.field public final b:LY/q;

.field public final c:LY/q;

.field public d:I

.field public e:Z

.field public f:Z

.field public g:I


# direct methods
.method public constructor <init>(Lv0/F;)V
    .locals 1

    .line 1
    invoke-direct {p0, p1}, LB0/e;-><init>(Lv0/F;)V

    .line 2
    .line 3
    .line 4
    new-instance p1, LY/q;

    .line 5
    .line 6
    sget-object v0, LZ/p;->a:[B

    .line 7
    .line 8
    invoke-direct {p1, v0}, LY/q;-><init>([B)V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, LB0/f;->b:LY/q;

    .line 12
    .line 13
    new-instance p1, LY/q;

    .line 14
    .line 15
    const/4 v0, 0x4

    .line 16
    invoke-direct {p1, v0}, LY/q;-><init>(I)V

    .line 17
    .line 18
    .line 19
    iput-object p1, p0, LB0/f;->c:LY/q;

    .line 20
    .line 21
    return-void
.end method
