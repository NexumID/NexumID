.class public abstract Lp2/e;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LF1/e;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, LF1/e;

    .line 2
    .line 3
    const-string v1, "NO_OWNER"

    .line 4
    .line 5
    const/4 v2, 0x3

    .line 6
    invoke-direct {v0, v2, v1}, LF1/e;-><init>(ILjava/lang/String;)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lp2/e;->a:LF1/e;

    .line 10
    .line 11
    return-void
.end method
