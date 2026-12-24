.class public final Lq2/q;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LM/v;

.field public final b:Lh/M;

.field public final c:Ljava/util/ArrayList;

.field public final d:Ljava/util/ArrayList;

.field public final e:Li0/a;

.field public f:Z

.field public final g:Lq2/b;

.field public h:Z

.field public i:Z

.field public final j:Lq2/b;

.field public final k:Lq2/b;

.field public final l:Lq2/b;

.field public final m:Ljavax/net/SocketFactory;

.field public n:Ljavax/net/ssl/SSLSocketFactory;

.field public o:Ljavax/net/ssl/X509TrustManager;

.field public final p:Ljava/util/List;

.field public final q:Ljava/util/List;

.field public final r:LC2/c;

.field public final s:Lq2/f;

.field public t:Ly2/l;

.field public u:I

.field public v:I

.field public final w:I


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, LM/v;

    .line 5
    .line 6
    const/4 v1, 0x6

    .line 7
    invoke-direct {v0, v1}, LM/v;-><init>(I)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lq2/q;->a:LM/v;

    .line 11
    .line 12
    new-instance v0, Lh/M;

    .line 13
    .line 14
    const/16 v1, 0x10

    .line 15
    .line 16
    invoke-direct {v0, v1}, Lh/M;-><init>(I)V

    .line 17
    .line 18
    .line 19
    iput-object v0, p0, Lq2/q;->b:Lh/M;

    .line 20
    .line 21
    new-instance v0, Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 24
    .line 25
    .line 26
    iput-object v0, p0, Lq2/q;->c:Ljava/util/ArrayList;

    .line 27
    .line 28
    new-instance v0, Ljava/util/ArrayList;

    .line 29
    .line 30
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 31
    .line 32
    .line 33
    iput-object v0, p0, Lq2/q;->d:Ljava/util/ArrayList;

    .line 34
    .line 35
    new-instance v0, Li0/a;

    .line 36
    .line 37
    const/16 v1, 0x9

    .line 38
    .line 39
    invoke-direct {v0, v1}, Li0/a;-><init>(I)V

    .line 40
    .line 41
    .line 42
    iput-object v0, p0, Lq2/q;->e:Li0/a;

    .line 43
    .line 44
    const/4 v0, 0x1

    .line 45
    iput-boolean v0, p0, Lq2/q;->f:Z

    .line 46
    .line 47
    sget-object v1, Lq2/b;->a:Lq2/b;

    .line 48
    .line 49
    iput-object v1, p0, Lq2/q;->g:Lq2/b;

    .line 50
    .line 51
    iput-boolean v0, p0, Lq2/q;->h:Z

    .line 52
    .line 53
    iput-boolean v0, p0, Lq2/q;->i:Z

    .line 54
    .line 55
    sget-object v0, Lq2/b;->b:Lq2/b;

    .line 56
    .line 57
    iput-object v0, p0, Lq2/q;->j:Lq2/b;

    .line 58
    .line 59
    sget-object v0, Lq2/b;->c:Lq2/b;

    .line 60
    .line 61
    iput-object v0, p0, Lq2/q;->k:Lq2/b;

    .line 62
    .line 63
    iput-object v1, p0, Lq2/q;->l:Lq2/b;

    .line 64
    .line 65
    invoke-static {}, Ljavax/net/SocketFactory;->getDefault()Ljavax/net/SocketFactory;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    const-string v1, "getDefault()"

    .line 70
    .line 71
    invoke-static {v0, v1}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    iput-object v0, p0, Lq2/q;->m:Ljavax/net/SocketFactory;

    .line 75
    .line 76
    sget-object v0, Lq2/r;->G:Ljava/util/List;

    .line 77
    .line 78
    iput-object v0, p0, Lq2/q;->p:Ljava/util/List;

    .line 79
    .line 80
    sget-object v0, Lq2/r;->F:Ljava/util/List;

    .line 81
    .line 82
    iput-object v0, p0, Lq2/q;->q:Ljava/util/List;

    .line 83
    .line 84
    sget-object v0, LC2/c;->a:LC2/c;

    .line 85
    .line 86
    iput-object v0, p0, Lq2/q;->r:LC2/c;

    .line 87
    .line 88
    sget-object v0, Lq2/f;->c:Lq2/f;

    .line 89
    .line 90
    iput-object v0, p0, Lq2/q;->s:Lq2/f;

    .line 91
    .line 92
    const/16 v0, 0x2710

    .line 93
    .line 94
    iput v0, p0, Lq2/q;->u:I

    .line 95
    .line 96
    iput v0, p0, Lq2/q;->v:I

    .line 97
    .line 98
    iput v0, p0, Lq2/q;->w:I

    .line 99
    .line 100
    return-void
.end method
