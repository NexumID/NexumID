.class public final Le1/o;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LV/Z;

.field public final b:I

.field public final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(LV/a0;IILjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-object p1, p1, LV/a0;->a:LG1/G;

    .line 5
    .line 6
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    check-cast p1, LV/Z;

    .line 11
    .line 12
    iput-object p1, p0, Le1/o;->a:LV/Z;

    .line 13
    .line 14
    iput p3, p0, Le1/o;->b:I

    .line 15
    .line 16
    iput-object p4, p0, Le1/o;->c:Ljava/lang/String;

    .line 17
    .line 18
    return-void
.end method
