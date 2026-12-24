.class public abstract Lh1/y;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lh1/z;

.field public final b:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lh1/z;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/database/Observable;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lh1/y;->a:Lh1/z;

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    iput v0, p0, Lh1/y;->b:I

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public abstract a()I
.end method

.method public abstract b(Lh1/U;I)V
.end method

.method public abstract c(Landroid/view/ViewGroup;)Lh1/U;
.end method
