.class public abstract Lv0/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lv0/z;


# instance fields
.field public final a:Lv0/z;


# direct methods
.method public constructor <init>(Lv0/z;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lv0/t;->a:Lv0/z;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final b()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lv0/t;->a:Lv0/z;

    .line 2
    .line 3
    invoke-interface {v0}, Lv0/z;->b()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    return v0
.end method

.method public h(J)Lv0/y;
    .locals 1

    .line 1
    iget-object v0, p0, Lv0/t;->a:Lv0/z;

    .line 2
    .line 3
    invoke-interface {v0, p1, p2}, Lv0/z;->h(J)Lv0/y;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    return-object p1
.end method

.method public k()J
    .locals 2

    .line 1
    iget-object v0, p0, Lv0/t;->a:Lv0/z;

    .line 2
    .line 3
    invoke-interface {v0}, Lv0/z;->k()J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method
