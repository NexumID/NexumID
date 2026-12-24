.class public final Lf0/k;
.super Ljava/lang/Exception;
.source "SourceFile"


# instance fields
.field public final g:LV/o;


# direct methods
.method public constructor <init>(LW/c;LV/o;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 2
    iput-object p2, p0, Lf0/k;->g:LV/o;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;LV/o;)V
    .locals 0

    .line 3
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 4
    iput-object p2, p0, Lf0/k;->g:LV/o;

    return-void
.end method
