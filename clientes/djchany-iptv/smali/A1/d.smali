.class public final LA1/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LA1/f;


# instance fields
.field public final a:Lz1/a;

.field public final b:Lx1/j;


# direct methods
.method public constructor <init>(Lz1/a;Lx1/j;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LA1/d;->a:Lz1/a;

    .line 5
    .line 6
    iput-object p2, p0, LA1/d;->b:Lx1/j;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 1
    iget-object v0, p0, LA1/d;->b:Lx1/j;

    .line 2
    .line 3
    instance-of v1, v0, Lx1/p;

    .line 4
    .line 5
    iget-object v2, p0, LA1/d;->a:Lz1/a;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    check-cast v0, Lx1/p;

    .line 10
    .line 11
    iget-object v0, v0, Lx1/p;->a:Landroid/graphics/drawable/Drawable;

    .line 12
    .line 13
    invoke-virtual {v2, v0}, Lz1/a;->e(Landroid/graphics/drawable/Drawable;)V

    .line 14
    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    instance-of v1, v0, Lx1/e;

    .line 18
    .line 19
    if-eqz v1, :cond_1

    .line 20
    .line 21
    check-cast v0, Lx1/e;

    .line 22
    .line 23
    iget-object v0, v0, Lx1/e;->a:Landroid/graphics/drawable/Drawable;

    .line 24
    .line 25
    invoke-virtual {v2, v0}, Lz1/a;->e(Landroid/graphics/drawable/Drawable;)V

    .line 26
    .line 27
    .line 28
    :goto_0
    return-void

    .line 29
    :cond_1
    new-instance v0, LM1/d;

    .line 30
    .line 31
    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    .line 32
    .line 33
    .line 34
    throw v0
.end method
