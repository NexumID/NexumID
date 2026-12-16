.class public final synthetic Ld0/V;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:Ld0/W;

.field public final synthetic h:Landroid/util/Pair;

.field public final synthetic i:Ln0/r;

.field public final synthetic j:Ln0/w;

.field public final synthetic k:Ljava/io/IOException;

.field public final synthetic l:Z


# direct methods
.method public synthetic constructor <init>(Ld0/W;Landroid/util/Pair;Ln0/r;Ln0/w;Ljava/io/IOException;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ld0/V;->g:Ld0/W;

    iput-object p2, p0, Ld0/V;->h:Landroid/util/Pair;

    iput-object p3, p0, Ld0/V;->i:Ln0/r;

    iput-object p4, p0, Ld0/V;->j:Ln0/w;

    iput-object p5, p0, Ld0/V;->k:Ljava/io/IOException;

    iput-boolean p6, p0, Ld0/V;->l:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 1
    iget-object v0, p0, Ld0/V;->g:Ld0/W;

    .line 2
    .line 3
    iget-object v0, v0, Ld0/W;->h:Ld0/Z;

    .line 4
    .line 5
    iget-object v1, v0, Ld0/Z;->h:Le0/e;

    .line 6
    .line 7
    iget-object v0, p0, Ld0/V;->h:Landroid/util/Pair;

    .line 8
    .line 9
    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Ljava/lang/Integer;

    .line 12
    .line 13
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 18
    .line 19
    move-object v3, v0

    .line 20
    check-cast v3, Ln0/A;

    .line 21
    .line 22
    iget-object v4, p0, Ld0/V;->i:Ln0/r;

    .line 23
    .line 24
    iget-object v5, p0, Ld0/V;->j:Ln0/w;

    .line 25
    .line 26
    iget-object v6, p0, Ld0/V;->k:Ljava/io/IOException;

    .line 27
    .line 28
    iget-boolean v7, p0, Ld0/V;->l:Z

    .line 29
    .line 30
    invoke-virtual/range {v1 .. v7}, Le0/e;->p(ILn0/A;Ln0/r;Ln0/w;Ljava/io/IOException;Z)V

    .line 31
    .line 32
    .line 33
    return-void
.end method
