.class public abstract Lx2/h;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lx2/g;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lx2/g;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lx2/h;->a:Lx2/g;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public a(Lx2/o;Lx2/A;)V
    .locals 1

    .line 1
    const-string v0, "connection"

    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "settings"

    invoke-static {p2, p1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public abstract b(Lx2/w;)V
.end method
