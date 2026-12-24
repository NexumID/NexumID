.class public final synthetic LE1/l0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic a:LE1/n0;

.field public final synthetic b:LE1/m0;


# direct methods
.method public synthetic constructor <init>(LE1/n0;LE1/m0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LE1/l0;->a:LE1/n0;

    iput-object p2, p0, LE1/l0;->b:LE1/m0;

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .locals 3

    .line 1
    iget-object v0, p0, LE1/l0;->a:LE1/n0;

    .line 2
    .line 3
    iget v1, v0, LE1/n0;->d:F

    .line 4
    .line 5
    const/high16 v2, 0x3f800000    # 1.0f

    .line 6
    .line 7
    cmpg-float v1, v1, v2

    .line 8
    .line 9
    if-nez v1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-static {p1}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    iget v1, v0, LE1/n0;->d:F

    .line 16
    .line 17
    invoke-static {p1, p2, v1}, LE1/r0;->i(Landroid/view/View;ZF)V

    .line 18
    .line 19
    .line 20
    :goto_0
    if-eqz p2, :cond_1

    .line 21
    .line 22
    iget-object p1, p0, LE1/l0;->b:LE1/m0;

    .line 23
    .line 24
    invoke-virtual {v0, p1}, LE1/n0;->d(LE1/m0;)Ljava/lang/Integer;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    if-eqz p1, :cond_1

    .line 29
    .line 30
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    .line 31
    .line 32
    .line 33
    move-result p1

    .line 34
    iget-object p2, v0, LE1/n0;->h:LY1/p;

    .line 35
    .line 36
    if-eqz p2, :cond_1

    .line 37
    .line 38
    iget-object v0, v0, LE1/n0;->i:Ljava/util/List;

    .line 39
    .line 40
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    invoke-interface {p2, v0, p1}, LY1/p;->h(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    :cond_1
    return-void
.end method
