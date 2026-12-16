.class public final LA1/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LA1/f;


# instance fields
.field public final a:Lz1/a;

.field public final b:Lx1/j;

.field public final c:I

.field public final d:Z


# direct methods
.method public constructor <init>(Lz1/a;Lx1/j;IZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, LA1/b;->a:Lz1/a;

    .line 5
    .line 6
    iput-object p2, p0, LA1/b;->b:Lx1/j;

    .line 7
    .line 8
    iput p3, p0, LA1/b;->c:I

    .line 9
    .line 10
    iput-boolean p4, p0, LA1/b;->d:Z

    .line 11
    .line 12
    if-lez p3, :cond_0

    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 16
    .line 17
    const-string p2, "durationMillis must be > 0."

    .line 18
    .line 19
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p1
.end method


# virtual methods
.method public final a()V
    .locals 11

    .line 1
    new-instance v7, Lq1/a;

    .line 2
    .line 3
    iget-object v8, p0, LA1/b;->a:Lz1/a;

    .line 4
    .line 5
    iget-object v0, v8, Lz1/a;->h:Landroid/widget/ImageView;

    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    iget-object v9, p0, LA1/b;->b:Lx1/j;

    .line 12
    .line 13
    invoke-virtual {v9}, Lx1/j;->a()Landroid/graphics/drawable/Drawable;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-virtual {v9}, Lx1/j;->b()Lx1/i;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iget-object v3, v0, Lx1/i;->w:Ly1/g;

    .line 22
    .line 23
    instance-of v10, v9, Lx1/p;

    .line 24
    .line 25
    if-eqz v10, :cond_1

    .line 26
    .line 27
    move-object v0, v9

    .line 28
    check-cast v0, Lx1/p;

    .line 29
    .line 30
    iget-boolean v0, v0, Lx1/p;->g:Z

    .line 31
    .line 32
    if-nez v0, :cond_0

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    const/4 v0, 0x0

    .line 36
    const/4 v5, 0x0

    .line 37
    goto :goto_1

    .line 38
    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 39
    const/4 v5, 0x1

    .line 40
    :goto_1
    iget-boolean v6, p0, LA1/b;->d:Z

    .line 41
    .line 42
    iget v4, p0, LA1/b;->c:I

    .line 43
    .line 44
    move-object v0, v7

    .line 45
    invoke-direct/range {v0 .. v6}, Lq1/a;-><init>(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Ly1/g;IZZ)V

    .line 46
    .line 47
    .line 48
    if-eqz v10, :cond_2

    .line 49
    .line 50
    invoke-virtual {v8, v7}, Lz1/a;->e(Landroid/graphics/drawable/Drawable;)V

    .line 51
    .line 52
    .line 53
    goto :goto_2

    .line 54
    :cond_2
    instance-of v0, v9, Lx1/e;

    .line 55
    .line 56
    if-eqz v0, :cond_3

    .line 57
    .line 58
    invoke-virtual {v8, v7}, Lz1/a;->e(Landroid/graphics/drawable/Drawable;)V

    .line 59
    .line 60
    .line 61
    :goto_2
    return-void

    .line 62
    :cond_3
    new-instance v0, LM1/d;

    .line 63
    .line 64
    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    .line 65
    .line 66
    .line 67
    throw v0
.end method
