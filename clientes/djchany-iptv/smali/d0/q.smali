.class public final Ld0/q;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lh/l;

.field public final b:LY/s;

.field public final c:LF1/i;

.field public d:LF1/i;

.field public final e:Ld0/c;

.field public f:LF1/i;

.field public final g:Ld0/c;

.field public final h:LE/j;

.field public final i:Landroid/os/Looper;

.field public final j:I

.field public final k:LV/c;

.field public l:Z

.field public final m:I

.field public final n:Z

.field public final o:Ld0/h0;

.field public final p:J

.field public final q:J

.field public final r:J

.field public final s:Ld0/i;

.field public final t:J

.field public final u:J

.field public final v:Z

.field public w:Z

.field public final x:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lh/l;LF1/i;LF1/i;)V
    .locals 6

    .line 1
    const/4 v0, 0x1

    .line 2
    new-instance v1, Ld0/c;

    .line 3
    .line 4
    const/4 v2, 0x2

    .line 5
    invoke-direct {v1, p1, v2}, Ld0/c;-><init>(Lh/l;I)V

    .line 6
    .line 7
    .line 8
    new-instance v2, LF1/k;

    .line 9
    .line 10
    invoke-direct {v2, v0}, LF1/k;-><init>(I)V

    .line 11
    .line 12
    .line 13
    new-instance v3, Ld0/c;

    .line 14
    .line 15
    const/4 v4, 0x3

    .line 16
    invoke-direct {v3, p1, v4}, Ld0/c;-><init>(Lh/l;I)V

    .line 17
    .line 18
    .line 19
    new-instance v4, LE/j;

    .line 20
    .line 21
    const/16 v5, 0x9

    .line 22
    .line 23
    invoke-direct {v4, v5}, LE/j;-><init>(I)V

    .line 24
    .line 25
    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    .line 28
    .line 29
    iput-object p1, p0, Ld0/q;->a:Lh/l;

    .line 30
    .line 31
    iput-object p2, p0, Ld0/q;->c:LF1/i;

    .line 32
    .line 33
    iput-object p3, p0, Ld0/q;->d:LF1/i;

    .line 34
    .line 35
    iput-object v1, p0, Ld0/q;->e:Ld0/c;

    .line 36
    .line 37
    iput-object v2, p0, Ld0/q;->f:LF1/i;

    .line 38
    .line 39
    iput-object v3, p0, Ld0/q;->g:Ld0/c;

    .line 40
    .line 41
    iput-object v4, p0, Ld0/q;->h:LE/j;

    .line 42
    .line 43
    sget p1, LY/x;->a:I

    .line 44
    .line 45
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 46
    .line 47
    .line 48
    move-result-object p1

    .line 49
    if-eqz p1, :cond_0

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_0
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    :goto_0
    iput-object p1, p0, Ld0/q;->i:Landroid/os/Looper;

    .line 57
    .line 58
    sget-object p1, LV/c;->b:LV/c;

    .line 59
    .line 60
    iput-object p1, p0, Ld0/q;->k:LV/c;

    .line 61
    .line 62
    iput v0, p0, Ld0/q;->m:I

    .line 63
    .line 64
    iput-boolean v0, p0, Ld0/q;->n:Z

    .line 65
    .line 66
    sget-object p1, Ld0/h0;->c:Ld0/h0;

    .line 67
    .line 68
    iput-object p1, p0, Ld0/q;->o:Ld0/h0;

    .line 69
    .line 70
    const-wide/16 p1, 0x1388

    .line 71
    .line 72
    iput-wide p1, p0, Ld0/q;->p:J

    .line 73
    .line 74
    const-wide/16 p1, 0x3a98

    .line 75
    .line 76
    iput-wide p1, p0, Ld0/q;->q:J

    .line 77
    .line 78
    const-wide/16 p1, 0xbb8

    .line 79
    .line 80
    iput-wide p1, p0, Ld0/q;->r:J

    .line 81
    .line 82
    const-wide/16 p1, 0x14

    .line 83
    .line 84
    invoke-static {p1, p2}, LY/x;->L(J)J

    .line 85
    .line 86
    .line 87
    move-result-wide p1

    .line 88
    const-wide/16 v1, 0x1f4

    .line 89
    .line 90
    invoke-static {v1, v2}, LY/x;->L(J)J

    .line 91
    .line 92
    .line 93
    move-result-wide v3

    .line 94
    new-instance p3, Ld0/i;

    .line 95
    .line 96
    invoke-direct {p3, p1, p2, v3, v4}, Ld0/i;-><init>(JJ)V

    .line 97
    .line 98
    .line 99
    iput-object p3, p0, Ld0/q;->s:Ld0/i;

    .line 100
    .line 101
    sget-object p1, LY/s;->a:LY/s;

    .line 102
    .line 103
    iput-object p1, p0, Ld0/q;->b:LY/s;

    .line 104
    .line 105
    iput-wide v1, p0, Ld0/q;->t:J

    .line 106
    .line 107
    const-wide/16 p1, 0x7d0

    .line 108
    .line 109
    iput-wide p1, p0, Ld0/q;->u:J

    .line 110
    .line 111
    iput-boolean v0, p0, Ld0/q;->v:Z

    .line 112
    .line 113
    const-string p1, ""

    .line 114
    .line 115
    iput-object p1, p0, Ld0/q;->x:Ljava/lang/String;

    .line 116
    .line 117
    const/16 p1, -0x3e8

    .line 118
    .line 119
    iput p1, p0, Ld0/q;->j:I

    .line 120
    .line 121
    return-void
.end method
