.class public abstract LD1/p;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static a:Landroid/content/Context;

.field public static final b:LM1/h;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, LC1/a;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, LC1/a;-><init>(I)V

    .line 5
    .line 6
    .line 7
    new-instance v1, LM1/h;

    .line 8
    .line 9
    invoke-direct {v1, v0}, LM1/h;-><init>(LY1/a;)V

    .line 10
    .line 11
    .line 12
    sput-object v1, LD1/p;->b:LM1/h;

    .line 13
    .line 14
    return-void
.end method

.method public static a()Lq2/r;
    .locals 1

    .line 1
    sget-object v0, LD1/p;->b:LM1/h;

    .line 2
    .line 3
    invoke-virtual {v0}, LM1/h;->getValue()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lq2/r;

    .line 8
    .line 9
    return-object v0
.end method
