.class public final LX/c;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final b:LX/c;


# instance fields
.field public final a:LG1/G;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, LX/c;

    .line 2
    .line 3
    sget-object v1, LG1/G;->h:LG1/E;

    .line 4
    .line 5
    sget-object v1, LG1/Y;->k:LG1/Y;

    .line 6
    .line 7
    invoke-direct {v0, v1}, LX/c;-><init>(Ljava/util/List;)V

    .line 8
    .line 9
    .line 10
    sput-object v0, LX/c;->b:LX/c;

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    invoke-static {v0}, LY/x;->G(I)V

    .line 14
    .line 15
    .line 16
    const/4 v0, 0x1

    .line 17
    invoke-static {v0}, LY/x;->G(I)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, LG1/G;->j(Ljava/util/Collection;)LG1/G;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    iput-object p1, p0, LX/c;->a:LG1/G;

    .line 9
    .line 10
    return-void
.end method
