.class public final synthetic Ld0/u;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY/h;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:I


# direct methods
.method public synthetic constructor <init>(II)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ld0/u;->g:I

    iput p2, p0, Ld0/u;->h:I

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)V
    .locals 2

    .line 1
    check-cast p1, LV/L;

    .line 2
    .line 3
    iget v0, p0, Ld0/u;->g:I

    .line 4
    .line 5
    iget v1, p0, Ld0/u;->h:I

    .line 6
    .line 7
    invoke-interface {p1, v0, v1}, LV/L;->i(II)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
