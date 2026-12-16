.class public final Lf0/n;
.super Ljava/lang/Exception;
.source "SourceFile"


# instance fields
.field public final g:I

.field public final h:Z

.field public final i:LV/o;


# direct methods
.method public constructor <init>(ILV/o;Z)V
    .locals 1

    .line 1
    const-string v0, "AudioTrack write failed: "

    .line 2
    .line 3
    invoke-static {p1, v0}, LE/h;->k(ILjava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-direct {p0, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iput-boolean p3, p0, Lf0/n;->h:Z

    .line 11
    .line 12
    iput p1, p0, Lf0/n;->g:I

    .line 13
    .line 14
    iput-object p2, p0, Lf0/n;->i:LV/o;

    .line 15
    .line 16
    return-void
.end method
