.class public final synthetic Ld0/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY/h;


# instance fields
.field public final synthetic g:I

.field public final synthetic h:LV/M;

.field public final synthetic i:LV/M;


# direct methods
.method public synthetic constructor <init>(ILV/M;LV/M;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ld0/y;->g:I

    iput-object p2, p0, Ld0/y;->h:LV/M;

    iput-object p3, p0, Ld0/y;->i:LV/M;

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)V
    .locals 3

    .line 1
    check-cast p1, LV/L;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Ld0/y;->h:LV/M;

    .line 7
    .line 8
    iget-object v1, p0, Ld0/y;->i:LV/M;

    .line 9
    .line 10
    iget v2, p0, Ld0/y;->g:I

    .line 11
    .line 12
    invoke-interface {p1, v2, v0, v1}, LV/L;->m(ILV/M;LV/M;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method
