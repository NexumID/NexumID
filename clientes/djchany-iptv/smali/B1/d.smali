.class public abstract LB1/d;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lx1/c;


# direct methods
.method static constructor <clinit>()V
    .locals 17

    .line 1
    new-instance v16, Lx1/c;

    .line 2
    .line 3
    sget-object v0, Li2/C;->a:Lo2/e;

    .line 4
    .line 5
    sget-object v0, Lm2/n;->a:Lj2/c;

    .line 6
    .line 7
    iget-object v1, v0, Lj2/c;->l:Lj2/c;

    .line 8
    .line 9
    sget-object v4, Lo2/d;->i:Lo2/d;

    .line 10
    .line 11
    sget-object v5, LA1/e;->a:LA1/c;

    .line 12
    .line 13
    sget-object v6, Ly1/d;->g:Ly1/d;

    .line 14
    .line 15
    sget-object v7, LB1/f;->a:Landroid/graphics/Bitmap$Config;

    .line 16
    .line 17
    sget-object v15, Lx1/b;->i:Lx1/b;

    .line 18
    .line 19
    const/4 v11, 0x0

    .line 20
    const/4 v12, 0x0

    .line 21
    const/4 v8, 0x1

    .line 22
    const/4 v9, 0x0

    .line 23
    const/4 v10, 0x0

    .line 24
    move-object/from16 v0, v16

    .line 25
    .line 26
    move-object v2, v4

    .line 27
    move-object v3, v4

    .line 28
    move-object v13, v15

    .line 29
    move-object v14, v15

    .line 30
    invoke-direct/range {v0 .. v15}, Lx1/c;-><init>(Li2/o;Li2/o;Li2/o;Li2/o;LA1/e;Ly1/d;Landroid/graphics/Bitmap$Config;ZZLandroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Lx1/b;Lx1/b;Lx1/b;)V

    .line 31
    .line 32
    .line 33
    sput-object v16, LB1/d;->a:Lx1/c;

    .line 34
    .line 35
    return-void
.end method

.method public static final a(Lx1/i;)Z
    .locals 4

    .line 1
    iget-object v0, p0, Lx1/i;->e:Ly1/d;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-eqz v0, :cond_3

    .line 9
    .line 10
    const/4 v2, 0x1

    .line 11
    if-eq v0, v2, :cond_2

    .line 12
    .line 13
    const/4 v3, 0x2

    .line 14
    if-ne v0, v3, :cond_1

    .line 15
    .line 16
    iget-object v0, p0, Lx1/i;->v:Ly1/i;

    .line 17
    .line 18
    instance-of v3, v0, Ly1/c;

    .line 19
    .line 20
    if-eqz v3, :cond_0

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    iget-object p0, p0, Lx1/i;->c:Lz1/a;

    .line 24
    .line 25
    instance-of v3, p0, Lz1/a;

    .line 26
    .line 27
    if-eqz v3, :cond_3

    .line 28
    .line 29
    instance-of v3, v0, Ly1/f;

    .line 30
    .line 31
    if-eqz v3, :cond_3

    .line 32
    .line 33
    iget-object p0, p0, Lz1/a;->h:Landroid/widget/ImageView;

    .line 34
    .line 35
    check-cast v0, Ly1/f;

    .line 36
    .line 37
    iget-object v0, v0, Ly1/f;->a:Landroid/widget/ImageView;

    .line 38
    .line 39
    if-ne p0, v0, :cond_3

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_1
    new-instance p0, LM1/d;

    .line 43
    .line 44
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    .line 45
    .line 46
    .line 47
    throw p0

    .line 48
    :cond_2
    :goto_0
    const/4 v1, 0x1

    .line 49
    :cond_3
    return v1
.end method

.method public static final b(Lx1/i;Ljava/lang/Integer;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 1
    if-eqz p1, :cond_2

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 4
    .line 5
    .line 6
    move-result p2

    .line 7
    if-nez p2, :cond_0

    .line 8
    .line 9
    const/4 p2, 0x0

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    iget-object p0, p0, Lx1/i;->a:Landroid/content/Context;

    .line 12
    .line 13
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    invoke-static {p0, p1}, Li/a;->l(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    .line 18
    .line 19
    .line 20
    move-result-object p2

    .line 21
    if-eqz p2, :cond_1

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_1
    const-string p0, "Invalid resource ID: "

    .line 25
    .line 26
    invoke-static {p1, p0}, LE/h;->k(ILjava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 31
    .line 32
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    throw p1

    .line 40
    :cond_2
    :goto_0
    return-object p2
.end method
