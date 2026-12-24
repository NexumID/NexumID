.class public final synthetic Ln0/D;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LY/c;


# instance fields
.field public final synthetic g:Lg0/d;

.field public final synthetic h:Ln0/r;

.field public final synthetic i:Ln0/w;

.field public final synthetic j:Ljava/io/IOException;

.field public final synthetic k:Z


# direct methods
.method public synthetic constructor <init>(Lg0/d;Ln0/r;Ln0/w;Ljava/io/IOException;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln0/D;->g:Lg0/d;

    iput-object p2, p0, Ln0/D;->h:Ln0/r;

    iput-object p3, p0, Ln0/D;->i:Ln0/w;

    iput-object p4, p0, Ln0/D;->j:Ljava/io/IOException;

    iput-boolean p5, p0, Ln0/D;->k:Z

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 7

    .line 1
    move-object v0, p1

    .line 2
    check-cast v0, Ln0/F;

    .line 3
    .line 4
    iget-object p1, p0, Ln0/D;->g:Lg0/d;

    .line 5
    .line 6
    iget v1, p1, Lg0/d;->a:I

    .line 7
    .line 8
    iget-object v3, p0, Ln0/D;->h:Ln0/r;

    .line 9
    .line 10
    iget-object v4, p0, Ln0/D;->i:Ln0/w;

    .line 11
    .line 12
    iget-object v5, p0, Ln0/D;->j:Ljava/io/IOException;

    .line 13
    .line 14
    iget-boolean v6, p0, Ln0/D;->k:Z

    .line 15
    .line 16
    iget-object v2, p1, Lg0/d;->b:Ln0/A;

    .line 17
    .line 18
    invoke-interface/range {v0 .. v6}, Ln0/F;->p(ILn0/A;Ln0/r;Ln0/w;Ljava/io/IOException;Z)V

    .line 19
    .line 20
    .line 21
    return-void
.end method
