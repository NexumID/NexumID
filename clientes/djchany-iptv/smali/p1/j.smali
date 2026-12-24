.class public final Lp1/j;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LD2/u;

.field public final b:Lp1/g;


# direct methods
.method public constructor <init>(JLD2/u;LD2/y;Lo2/d;)V
    .locals 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p3, p0, Lp1/j;->a:LD2/u;

    .line 5
    .line 6
    new-instance v6, Lp1/g;

    .line 7
    .line 8
    move-object v0, v6

    .line 9
    move-wide v1, p1

    .line 10
    move-object v3, p3

    .line 11
    move-object v4, p4

    .line 12
    move-object v5, p5

    .line 13
    invoke-direct/range {v0 .. v5}, Lp1/g;-><init>(JLD2/u;LD2/y;Lo2/d;)V

    .line 14
    .line 15
    .line 16
    iput-object v6, p0, Lp1/j;->b:Lp1/g;

    .line 17
    .line 18
    return-void
.end method
