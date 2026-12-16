.class public final Lg2/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lg2/i;
.implements Lg2/d;


# static fields
.field public static final a:Lg2/e;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lg2/e;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lg2/e;->a:Lg2/e;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final bridge synthetic a(I)Lg2/i;
    .locals 0

    .line 1
    sget-object p1, Lg2/e;->a:Lg2/e;

    .line 2
    .line 3
    return-object p1
.end method

.method public final bridge synthetic b()Lg2/i;
    .locals 1

    .line 1
    sget-object v0, Lg2/e;->a:Lg2/e;

    .line 2
    .line 3
    return-object v0
.end method

.method public final iterator()Ljava/util/Iterator;
    .locals 1

    .line 1
    sget-object v0, LN1/q;->g:LN1/q;

    .line 2
    .line 3
    return-object v0
.end method
