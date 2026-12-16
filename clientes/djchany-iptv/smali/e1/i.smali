.class public final synthetic Le1/i;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic g:Le1/j;

.field public final synthetic h:I


# direct methods
.method public synthetic constructor <init>(Le1/j;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le1/i;->g:Le1/j;

    iput p2, p0, Le1/i;->h:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 1
    iget-object p1, p0, Le1/i;->g:Le1/j;

    .line 2
    .line 3
    iget v0, p1, Le1/j;->e:I

    .line 4
    .line 5
    iget v1, p0, Le1/i;->h:I

    .line 6
    .line 7
    iget-object v2, p1, Le1/j;->f:Le1/r;

    .line 8
    .line 9
    if-eq v1, v0, :cond_0

    .line 10
    .line 11
    iget-object p1, p1, Le1/j;->d:[F

    .line 12
    .line 13
    aget p1, p1, v1

    .line 14
    .line 15
    invoke-static {v2, p1}, Le1/r;->a(Le1/r;F)V

    .line 16
    .line 17
    .line 18
    :cond_0
    iget-object p1, v2, Le1/r;->q:Landroid/widget/PopupWindow;

    .line 19
    .line 20
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 21
    .line 22
    .line 23
    return-void
.end method
