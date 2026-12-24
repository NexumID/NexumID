.class public final synthetic Ld0/S;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ln0/B;


# instance fields
.field public final synthetic a:Ld0/Z;


# direct methods
.method public synthetic constructor <init>(Ld0/Z;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld0/S;->a:Ld0/Z;

    return-void
.end method


# virtual methods
.method public final a(Ln0/a;LV/T;)V
    .locals 0

    .line 1
    iget-object p1, p0, Ld0/S;->a:Ld0/Z;

    .line 2
    .line 3
    iget-object p1, p1, Ld0/Z;->e:Ld0/I;

    .line 4
    .line 5
    const/4 p2, 0x2

    .line 6
    iget-object p1, p1, Ld0/I;->o:LY/u;

    .line 7
    .line 8
    invoke-virtual {p1, p2}, LY/u;->d(I)V

    .line 9
    .line 10
    .line 11
    const/16 p2, 0x16

    .line 12
    .line 13
    invoke-virtual {p1, p2}, LY/u;->e(I)Z

    .line 14
    .line 15
    .line 16
    return-void
.end method
