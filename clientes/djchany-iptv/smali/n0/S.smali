.class public final Ln0/S;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ln0/z;


# instance fields
.field public final a:LB/c;

.field public final b:LA0/a;

.field public final c:LE/d;

.field public final d:Lf1/d;

.field public final e:I


# direct methods
.method public constructor <init>(LB/c;Lv0/l;)V
    .locals 3

    .line 1
    new-instance v0, LA0/a;

    .line 2
    .line 3
    const/16 v1, 0x13

    .line 4
    .line 5
    invoke-direct {v0, v1, p2}, LA0/a;-><init>(ILjava/lang/Object;)V

    .line 6
    .line 7
    .line 8
    new-instance p2, LE/d;

    .line 9
    .line 10
    const/16 v1, 0x1c

    .line 11
    .line 12
    invoke-direct {p2, v1}, LE/d;-><init>(I)V

    .line 13
    .line 14
    .line 15
    new-instance v1, Lf1/d;

    .line 16
    .line 17
    const/16 v2, 0xf

    .line 18
    .line 19
    invoke-direct {v1, v2}, Lf1/d;-><init>(I)V

    .line 20
    .line 21
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object p1, p0, Ln0/S;->a:LB/c;

    .line 26
    .line 27
    iput-object v0, p0, Ln0/S;->b:LA0/a;

    .line 28
    .line 29
    iput-object p2, p0, Ln0/S;->c:LE/d;

    .line 30
    .line 31
    iput-object v1, p0, Ln0/S;->d:Lf1/d;

    .line 32
    .line 33
    const/high16 p1, 0x100000

    .line 34
    .line 35
    iput p1, p0, Ln0/S;->e:I

    .line 36
    .line 37
    return-void
.end method


# virtual methods
.method public final a(Z)Ln0/z;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final b(LB2/a;)Ln0/z;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final c(LV/z;)Ln0/a;
    .locals 9

    .line 1
    iget-object v0, p1, LV/z;->b:LV/w;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    new-instance v0, Ln0/T;

    .line 7
    .line 8
    iget-object v1, p0, Ln0/S;->c:LE/d;

    .line 9
    .line 10
    invoke-virtual {v1, p1}, LE/d;->z(LV/z;)Lg0/g;

    .line 11
    .line 12
    .line 13
    move-result-object v5

    .line 14
    iget-object v6, p0, Ln0/S;->d:Lf1/d;

    .line 15
    .line 16
    iget-object v4, p0, Ln0/S;->b:LA0/a;

    .line 17
    .line 18
    iget v7, p0, Ln0/S;->e:I

    .line 19
    .line 20
    iget-object v3, p0, Ln0/S;->a:LB/c;

    .line 21
    .line 22
    const/4 v8, 0x0

    .line 23
    move-object v1, v0

    .line 24
    move-object v2, p1

    .line 25
    invoke-direct/range {v1 .. v8}, Ln0/T;-><init>(LV/z;LB/c;LA0/a;Lg0/g;Lf1/d;IZ)V

    .line 26
    .line 27
    .line 28
    return-object v0
.end method
