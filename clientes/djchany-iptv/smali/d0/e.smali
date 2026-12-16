.class public final Ld0/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:LF1/i;

.field public final b:Ld0/d;

.field public c:Ld0/A;

.field public d:I

.field public e:F


# direct methods
.method public constructor <init>(Lh/l;Landroid/os/Handler;Ld0/A;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/high16 v0, 0x3f800000    # 1.0f

    .line 5
    .line 6
    iput v0, p0, Ld0/e;->e:F

    .line 7
    .line 8
    new-instance v0, Ld0/c;

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    invoke-direct {v0, p1, v1}, Ld0/c;-><init>(Lh/l;I)V

    .line 12
    .line 13
    .line 14
    instance-of p1, v0, Ljava/io/Serializable;

    .line 15
    .line 16
    if-eqz p1, :cond_0

    .line 17
    .line 18
    new-instance p1, LF1/j;

    .line 19
    .line 20
    invoke-direct {p1, v0}, LF1/j;-><init>(LF1/i;)V

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance p1, LF1/l;

    .line 25
    .line 26
    invoke-direct {p1, v0}, LF1/l;-><init>(LF1/i;)V

    .line 27
    .line 28
    .line 29
    :goto_0
    iput-object p1, p0, Ld0/e;->a:LF1/i;

    .line 30
    .line 31
    iput-object p3, p0, Ld0/e;->c:Ld0/A;

    .line 32
    .line 33
    new-instance p1, Ld0/d;

    .line 34
    .line 35
    invoke-direct {p1, p0, p2}, Ld0/d;-><init>(Ld0/e;Landroid/os/Handler;)V

    .line 36
    .line 37
    .line 38
    iput-object p1, p0, Ld0/e;->b:Ld0/d;

    .line 39
    .line 40
    const/4 p1, 0x0

    .line 41
    iput p1, p0, Ld0/e;->d:I

    .line 42
    .line 43
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 3

    .line 1
    iget v0, p0, Ld0/e;->d:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-eq v0, v1, :cond_2

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    sget v0, LY/x;->a:I

    .line 10
    .line 11
    const/16 v1, 0x1a

    .line 12
    .line 13
    iget-object v2, p0, Ld0/e;->a:LF1/i;

    .line 14
    .line 15
    if-lt v0, v1, :cond_1

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_1
    invoke-interface {v2}, LF1/i;->get()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    check-cast v0, Landroid/media/AudioManager;

    .line 23
    .line 24
    iget-object v1, p0, Ld0/e;->b:Ld0/d;

    .line 25
    .line 26
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    .line 27
    .line 28
    .line 29
    :cond_2
    :goto_0
    return-void
.end method

.method public final b(I)V
    .locals 3

    .line 1
    iget v0, p0, Ld0/e;->d:I

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iput p1, p0, Ld0/e;->d:I

    .line 7
    .line 8
    const/4 v0, 0x4

    .line 9
    if-ne p1, v0, :cond_1

    .line 10
    .line 11
    const p1, 0x3e4ccccd    # 0.2f

    .line 12
    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_1
    const/high16 p1, 0x3f800000    # 1.0f

    .line 16
    .line 17
    :goto_0
    iget v0, p0, Ld0/e;->e:F

    .line 18
    .line 19
    cmpl-float v0, v0, p1

    .line 20
    .line 21
    if-nez v0, :cond_2

    .line 22
    .line 23
    return-void

    .line 24
    :cond_2
    iput p1, p0, Ld0/e;->e:F

    .line 25
    .line 26
    iget-object p1, p0, Ld0/e;->c:Ld0/A;

    .line 27
    .line 28
    if-eqz p1, :cond_3

    .line 29
    .line 30
    iget-object p1, p1, Ld0/A;->g:Ld0/D;

    .line 31
    .line 32
    iget-object v0, p1, Ld0/D;->B:Ld0/e;

    .line 33
    .line 34
    iget v0, v0, Ld0/e;->e:F

    .line 35
    .line 36
    iget v1, p1, Ld0/D;->Y:F

    .line 37
    .line 38
    mul-float v1, v1, v0

    .line 39
    .line 40
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    const/4 v1, 0x1

    .line 45
    const/4 v2, 0x2

    .line 46
    invoke-virtual {p1, v1, v2, v0}, Ld0/D;->R(IILjava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    :cond_3
    return-void
.end method

.method public final c(IZ)I
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    const/4 p2, 0x1

    .line 3
    invoke-virtual {p0}, Ld0/e;->a()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, p1}, Ld0/e;->b(I)V

    .line 7
    .line 8
    .line 9
    return p2
.end method
