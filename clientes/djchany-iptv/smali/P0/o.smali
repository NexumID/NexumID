.class public final LP0/o;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LP0/t;

.field public final b:LP0/w;

.field public final c:Lv0/F;

.field public final d:Lv0/G;

.field public e:I


# direct methods
.method public constructor <init>(LP0/t;LP0/w;Lv0/F;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LP0/o;->a:LP0/t;

    .line 5
    .line 6
    iput-object p2, p0, LP0/o;->b:LP0/w;

    .line 7
    .line 8
    iput-object p3, p0, LP0/o;->c:Lv0/F;

    .line 9
    .line 10
    iget-object p1, p1, LP0/t;->g:LV/o;

    .line 11
    .line 12
    iget-object p1, p1, LV/o;->n:Ljava/lang/String;

    .line 13
    .line 14
    const-string p2, "audio/true-hd"

    .line 15
    .line 16
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    if-eqz p1, :cond_0

    .line 21
    .line 22
    new-instance p1, Lv0/G;

    .line 23
    .line 24
    invoke-direct {p1}, Lv0/G;-><init>()V

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    const/4 p1, 0x0

    .line 29
    :goto_0
    iput-object p1, p0, LP0/o;->d:Lv0/G;

    .line 30
    .line 31
    return-void
.end method
