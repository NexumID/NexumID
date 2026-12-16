.class public final LB/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LM/q;
.implements La0/g;
.implements LS0/j;
.implements Lv0/h;
.implements Lb1/B;
.implements LJ/j;
.implements Li0/q;
.implements Lk0/k;
.implements Lk0/l;
.implements Lr0/o;


# instance fields
.field public final synthetic g:I

.field public h:Ljava/lang/Object;

.field public i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(CI)V
    .locals 0

    .line 1
    iput p2, p0, LB/c;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(I)V
    .locals 3

    const/16 v0, 0x17

    iput v0, p0, LB/c;->g:I

    .line 32
    new-instance v0, Lk0/c;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lk0/c;-><init>(II)V

    new-instance v1, Lk0/c;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v2}, Lk0/c;-><init>(II)V

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 35
    iput-object v1, p0, LB/c;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(IB)V
    .locals 0

    iput p1, p0, LB/c;->g:I

    sparse-switch p1, :sswitch_data_0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    const/16 p2, 0x200

    invoke-direct {p1, p2}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 5
    new-instance p2, Ljava/io/DataOutputStream;

    invoke-direct {p2, p1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object p2, p0, LB/c;->i:Ljava/lang/Object;

    return-void

    .line 6
    :sswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    new-instance p1, Lq/i;

    const/4 p2, 0x0

    .line 8
    invoke-direct {p1, p2}, Lq/i;-><init>(I)V

    .line 9
    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 10
    new-instance p1, Lq/g;

    invoke-direct {p1}, Lq/g;-><init>()V

    iput-object p1, p0, LB/c;->i:Ljava/lang/Object;

    return-void

    .line 11
    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 13
    new-instance p1, Landroid/util/SparseIntArray;

    invoke-direct {p1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object p1, p0, LB/c;->i:Ljava/lang/Object;

    return-void

    .line 14
    :sswitch_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 15
    new-instance p1, LY/q;

    invoke-direct {p1}, LY/q;-><init>()V

    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 16
    new-instance p1, La1/b;

    invoke-direct {p1}, La1/b;-><init>()V

    iput-object p1, p0, LB/c;->i:Ljava/lang/Object;

    return-void

    .line 17
    :sswitch_3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x6 -> :sswitch_3
        0x7 -> :sswitch_2
        0x11 -> :sswitch_1
        0x14 -> :sswitch_0
    .end sparse-switch
.end method

.method public constructor <init>(LY/v;)V
    .locals 1

    const/16 v0, 0x8

    iput v0, p0, LB/c;->g:I

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 31
    new-instance p1, LY/q;

    invoke-direct {p1}, LY/q;-><init>()V

    iput-object p1, p0, LB/c;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/media/MediaCodec$CryptoInfo;)V
    .locals 1

    const/16 v0, 0xb

    iput v0, p0, LB/c;->g:I

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 53
    invoke-static {}, LA/g;->d()Landroid/media/MediaCodec$CryptoInfo$Pattern;

    move-result-object p1

    iput-object p1, p0, LB/c;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/media/MediaCodec;LE/o;)V
    .locals 2

    const/16 v0, 0x18

    iput v0, p0, LB/c;->g:I

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 41
    iput-object p2, p0, LB/c;->i:Ljava/lang/Object;

    .line 42
    sget v0, LY/x;->a:I

    const/16 v1, 0x23

    if-lt v0, v1, :cond_1

    if-eqz p2, :cond_1

    .line 43
    iget-object v0, p2, LE/o;->i:Ljava/lang/Object;

    check-cast v0, Landroid/media/LoudnessCodecController;

    if-eqz v0, :cond_0

    invoke-static {v0, p1}, Lk0/a;->e(Landroid/media/LoudnessCodecController;Landroid/media/MediaCodec;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 44
    :cond_0
    iget-object p2, p2, LE/o;->g:Ljava/lang/Object;

    check-cast p2, Ljava/util/HashSet;

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, LY/l;->i(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public constructor <init>(Landroid/widget/EditText;)V
    .locals 5

    const/4 v0, 0x3

    iput v0, p0, LB/c;->g:I

    const/4 v0, 0x0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 56
    new-instance v1, LO/i;

    invoke-direct {v1, p1}, LO/i;-><init>(Landroid/widget/EditText;)V

    iput-object v1, p0, LB/c;->i:Ljava/lang/Object;

    .line 57
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 58
    sget-object v1, LO/a;->b:LO/a;

    if-nez v1, :cond_1

    .line 59
    sget-object v1, LO/a;->a:Ljava/lang/Object;

    monitor-enter v1

    .line 60
    :try_start_0
    sget-object v2, LO/a;->b:LO/a;

    if-nez v2, :cond_0

    .line 61
    new-instance v2, LO/a;

    .line 62
    invoke-direct {v2}, Landroid/text/Editable$Factory;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 63
    :try_start_1
    const-string v3, "android.text.DynamicLayout$ChangeWatcher"

    .line 64
    const-class v4, LO/a;

    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v4

    invoke-static {v3, v0, v4}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    move-result-object v0

    sput-object v0, LO/a;->c:Ljava/lang/Class;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 65
    :catchall_0
    :try_start_2
    sput-object v2, LO/a;->b:LO/a;

    goto :goto_0

    :catchall_1
    move-exception p1

    goto :goto_1

    .line 66
    :cond_0
    :goto_0
    monitor-exit v1

    goto :goto_2

    :goto_1
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1

    .line 67
    :cond_1
    :goto_2
    sget-object v0, LO/a;->b:LO/a;

    .line 68
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEditableFactory(Landroid/text/Editable$Factory;)V

    return-void
.end method

.method public constructor <init>(Lb1/D;)V
    .locals 2

    const/16 v0, 0x9

    iput v0, p0, LB/c;->g:I

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LB/c;->i:Ljava/lang/Object;

    .line 74
    new-instance p1, LT0/f;

    const/4 v0, 0x4

    new-array v1, v0, [B

    .line 75
    invoke-direct {p1, v1, v0}, LT0/f;-><init>([BI)V

    .line 76
    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lh/D;LM/v;)V
    .locals 1

    const/16 v0, 0x10

    iput v0, p0, LB/c;->g:I

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LB/c;->i:Ljava/lang/Object;

    .line 78
    iput-object p2, p0, LB/c;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lh/l;)V
    .locals 1

    const/16 v0, 0xe

    iput v0, p0, LB/c;->g:I

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lh/l;La0/g;)V
    .locals 1

    const/4 v0, 0x5

    iput v0, p0, LB/c;->g:I

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 38
    iput-object p2, p0, LB/c;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lh1/D;)V
    .locals 1

    const/16 v0, 0x13

    iput v0, p0, LB/c;->g:I

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 47
    new-instance p1, LW0/a;

    .line 48
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput v0, p1, LW0/a;->a:I

    .line 50
    iput-object p1, p0, LB/c;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Li0/a;)V
    .locals 1

    const/16 v0, 0x1c

    iput v0, p0, LB/c;->g:I

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 72
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, LB/c;->i:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;ILjava/lang/Object;)V
    .locals 0

    .line 2
    iput p2, p0, LB/c;->g:I

    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    iput-object p3, p0, LB/c;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/util/List;)V
    .locals 1

    const/16 v0, 0xa

    iput v0, p0, LB/c;->g:I

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 21
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-array p1, p1, [Lv0/F;

    iput-object p1, p0, LB/c;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/regex/Matcher;Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x15

    iput v0, p0, LB/c;->g:I

    const-string v0, "input"

    invoke-static {p2, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 69
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lt0/t;Lt0/x;)V
    .locals 1

    const/16 v0, 0x1b

    iput v0, p0, LB/c;->g:I

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 24
    iput-object p2, p0, LB/c;->i:Ljava/lang/Object;

    .line 25
    new-instance p1, LV/n;

    invoke-direct {p1}, LV/n;-><init>()V

    .line 26
    new-instance p2, LV/o;

    invoke-direct {p2, p1}, LV/o;-><init>(LV/n;)V

    return-void
.end method

.method public static N(II)I
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x0

    .line 3
    const/4 v2, 0x0

    .line 4
    const/4 v3, 0x0

    .line 5
    :goto_0
    const/4 v4, 0x1

    .line 6
    if-ge v1, p0, :cond_2

    .line 7
    .line 8
    add-int/lit8 v2, v2, 0x1

    .line 9
    .line 10
    if-ne v2, p1, :cond_0

    .line 11
    .line 12
    add-int/lit8 v3, v3, 0x1

    .line 13
    .line 14
    const/4 v2, 0x0

    .line 15
    goto :goto_1

    .line 16
    :cond_0
    if-le v2, p1, :cond_1

    .line 17
    .line 18
    add-int/lit8 v3, v3, 0x1

    .line 19
    .line 20
    const/4 v2, 0x1

    .line 21
    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_2
    add-int/2addr v2, v4

    .line 25
    if-le v2, p1, :cond_3

    .line 26
    .line 27
    add-int/lit8 v3, v3, 0x1

    .line 28
    .line 29
    :cond_3
    return v3
.end method


# virtual methods
.method public A(Li0/m;Li0/j;)Lr0/o;
    .locals 2

    .line 1
    new-instance v0, LB/c;

    .line 2
    .line 3
    iget-object v1, p0, LB/c;->h:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Lf1/d;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    new-instance v1, Li0/p;

    .line 11
    .line 12
    invoke-direct {v1, p1, p2}, Li0/p;-><init>(Li0/m;Li0/j;)V

    .line 13
    .line 14
    .line 15
    iget-object p1, p0, LB/c;->i:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast p1, Ljava/util/List;

    .line 18
    .line 19
    const/16 p2, 0x19

    .line 20
    .line 21
    invoke-direct {v0, v1, p2, p1}, LB/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    return-object v0
.end method

.method public B([BIILS0/i;LY/c;)V
    .locals 19

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move/from16 v0, p2

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, -0x1

    .line 7
    const/4 v4, 0x2

    .line 8
    const/4 v5, 0x1

    .line 9
    add-int v6, v0, p3

    .line 10
    .line 11
    iget-object v7, v1, LB/c;->h:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v7, LY/q;

    .line 14
    .line 15
    move-object/from16 v8, p1

    .line 16
    .line 17
    invoke-virtual {v7, v8, v6}, LY/q;->E([BI)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v7, v0}, LY/q;->G(I)V

    .line 21
    .line 22
    .line 23
    new-instance v0, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 26
    .line 27
    .line 28
    :try_start_0
    invoke-static {v7}, La1/j;->d(LY/q;)V
    :try_end_0
    .catch LV/G; {:try_start_0 .. :try_end_0} :catch_0

    .line 29
    .line 30
    .line 31
    :goto_0
    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 32
    .line 33
    invoke-virtual {v7, v6}, LY/q;->i(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v6

    .line 37
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    if-nez v6, :cond_0

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_0
    new-instance v6, Ljava/util/ArrayList;

    .line 45
    .line 46
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 47
    .line 48
    .line 49
    :cond_1
    :goto_1
    const/4 v8, -0x1

    .line 50
    const/4 v9, 0x0

    .line 51
    :goto_2
    if-ne v8, v3, :cond_5

    .line 52
    .line 53
    iget v9, v7, LY/q;->b:I

    .line 54
    .line 55
    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 56
    .line 57
    invoke-virtual {v7, v8}, LY/q;->i(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v8

    .line 61
    if-nez v8, :cond_2

    .line 62
    .line 63
    const/4 v8, 0x0

    .line 64
    goto :goto_2

    .line 65
    :cond_2
    const-string v11, "STYLE"

    .line 66
    .line 67
    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result v11

    .line 71
    if-eqz v11, :cond_3

    .line 72
    .line 73
    const/4 v8, 0x2

    .line 74
    goto :goto_2

    .line 75
    :cond_3
    const-string v11, "NOTE"

    .line 76
    .line 77
    invoke-virtual {v8, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 78
    .line 79
    .line 80
    move-result v8

    .line 81
    if-eqz v8, :cond_4

    .line 82
    .line 83
    const/4 v8, 0x1

    .line 84
    goto :goto_2

    .line 85
    :cond_4
    const/4 v8, 0x3

    .line 86
    goto :goto_2

    .line 87
    :cond_5
    invoke-virtual {v7, v9}, LY/q;->G(I)V

    .line 88
    .line 89
    .line 90
    if-eqz v8, :cond_3b

    .line 91
    .line 92
    if-ne v8, v5, :cond_6

    .line 93
    .line 94
    :goto_3
    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 95
    .line 96
    invoke-virtual {v7, v8}, LY/q;->i(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v8

    .line 100
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 101
    .line 102
    .line 103
    move-result v8

    .line 104
    if-nez v8, :cond_1

    .line 105
    .line 106
    goto :goto_3

    .line 107
    :cond_6
    const/4 v9, 0x0

    .line 108
    if-ne v8, v4, :cond_36

    .line 109
    .line 110
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    .line 111
    .line 112
    .line 113
    move-result v8

    .line 114
    if-eqz v8, :cond_35

    .line 115
    .line 116
    sget-object v8, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 117
    .line 118
    invoke-virtual {v7, v8}, LY/q;->i(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    iget-object v8, v1, LB/c;->i:Ljava/lang/Object;

    .line 122
    .line 123
    check-cast v8, La1/b;

    .line 124
    .line 125
    iget-object v11, v8, La1/b;->b:Ljava/lang/StringBuilder;

    .line 126
    .line 127
    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 128
    .line 129
    .line 130
    iget v12, v7, LY/q;->b:I

    .line 131
    .line 132
    :goto_4
    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 133
    .line 134
    invoke-virtual {v7, v13}, LY/q;->i(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v13

    .line 138
    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 139
    .line 140
    .line 141
    move-result v13

    .line 142
    if-eqz v13, :cond_34

    .line 143
    .line 144
    iget-object v13, v7, LY/q;->a:[B

    .line 145
    .line 146
    iget v14, v7, LY/q;->b:I

    .line 147
    .line 148
    iget-object v8, v8, La1/b;->a:LY/q;

    .line 149
    .line 150
    invoke-virtual {v8, v13, v14}, LY/q;->E([BI)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {v8, v12}, LY/q;->G(I)V

    .line 154
    .line 155
    .line 156
    new-instance v12, Ljava/util/ArrayList;

    .line 157
    .line 158
    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    .line 159
    .line 160
    .line 161
    :goto_5
    invoke-static {v8}, La1/b;->c(LY/q;)V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v8}, LY/q;->a()I

    .line 165
    .line 166
    .line 167
    move-result v13

    .line 168
    const-string v14, "{"

    .line 169
    .line 170
    const-string v15, ""

    .line 171
    .line 172
    const/4 v10, 0x5

    .line 173
    if-ge v13, v10, :cond_7

    .line 174
    .line 175
    :goto_6
    move-object v4, v9

    .line 176
    goto/16 :goto_a

    .line 177
    .line 178
    :cond_7
    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 179
    .line 180
    invoke-virtual {v8, v10, v13}, LY/q;->s(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object v10

    .line 184
    const-string v13, "::cue"

    .line 185
    .line 186
    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 187
    .line 188
    .line 189
    move-result v10

    .line 190
    if-nez v10, :cond_8

    .line 191
    .line 192
    goto :goto_6

    .line 193
    :cond_8
    iget v10, v8, LY/q;->b:I

    .line 194
    .line 195
    invoke-static {v8, v11}, La1/b;->b(LY/q;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 196
    .line 197
    .line 198
    move-result-object v13

    .line 199
    if-nez v13, :cond_9

    .line 200
    .line 201
    goto :goto_6

    .line 202
    :cond_9
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    move-result v16

    .line 206
    if-eqz v16, :cond_a

    .line 207
    .line 208
    invoke-virtual {v8, v10}, LY/q;->G(I)V

    .line 209
    .line 210
    .line 211
    move-object v4, v15

    .line 212
    goto :goto_a

    .line 213
    :cond_a
    const-string v10, "("

    .line 214
    .line 215
    invoke-virtual {v10, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 216
    .line 217
    .line 218
    move-result v10

    .line 219
    if-eqz v10, :cond_d

    .line 220
    .line 221
    iget v10, v8, LY/q;->b:I

    .line 222
    .line 223
    iget v13, v8, LY/q;->c:I

    .line 224
    .line 225
    const/16 v16, 0x0

    .line 226
    .line 227
    :goto_7
    if-ge v10, v13, :cond_c

    .line 228
    .line 229
    if-nez v16, :cond_c

    .line 230
    .line 231
    iget-object v4, v8, LY/q;->a:[B

    .line 232
    .line 233
    add-int/lit8 v17, v10, 0x1

    .line 234
    .line 235
    aget-byte v4, v4, v10

    .line 236
    .line 237
    int-to-char v4, v4

    .line 238
    const/16 v10, 0x29

    .line 239
    .line 240
    if-ne v4, v10, :cond_b

    .line 241
    .line 242
    const/4 v4, 0x1

    .line 243
    goto :goto_8

    .line 244
    :cond_b
    const/4 v4, 0x0

    .line 245
    :goto_8
    move/from16 v16, v4

    .line 246
    .line 247
    move/from16 v10, v17

    .line 248
    .line 249
    const/4 v4, 0x2

    .line 250
    goto :goto_7

    .line 251
    :cond_c
    add-int/2addr v10, v3

    .line 252
    iget v4, v8, LY/q;->b:I

    .line 253
    .line 254
    sub-int/2addr v10, v4

    .line 255
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 256
    .line 257
    invoke-virtual {v8, v10, v4}, LY/q;->s(ILjava/nio/charset/Charset;)Ljava/lang/String;

    .line 258
    .line 259
    .line 260
    move-result-object v4

    .line 261
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 262
    .line 263
    .line 264
    move-result-object v4

    .line 265
    goto :goto_9

    .line 266
    :cond_d
    move-object v4, v9

    .line 267
    :goto_9
    invoke-static {v8, v11}, La1/b;->b(LY/q;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object v10

    .line 271
    const-string v13, ")"

    .line 272
    .line 273
    invoke-virtual {v13, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 274
    .line 275
    .line 276
    move-result v10

    .line 277
    if-nez v10, :cond_e

    .line 278
    .line 279
    goto :goto_6

    .line 280
    :cond_e
    :goto_a
    if-eqz v4, :cond_32

    .line 281
    .line 282
    invoke-static {v8, v11}, La1/b;->b(LY/q;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 283
    .line 284
    .line 285
    move-result-object v10

    .line 286
    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 287
    .line 288
    .line 289
    move-result v10

    .line 290
    if-nez v10, :cond_f

    .line 291
    .line 292
    goto/16 :goto_1b

    .line 293
    .line 294
    :cond_f
    new-instance v10, La1/c;

    .line 295
    .line 296
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 297
    .line 298
    .line 299
    iput-object v15, v10, La1/c;->a:Ljava/lang/String;

    .line 300
    .line 301
    iput-object v15, v10, La1/c;->b:Ljava/lang/String;

    .line 302
    .line 303
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    .line 304
    .line 305
    .line 306
    move-result-object v13

    .line 307
    iput-object v13, v10, La1/c;->c:Ljava/util/Set;

    .line 308
    .line 309
    iput-object v15, v10, La1/c;->d:Ljava/lang/String;

    .line 310
    .line 311
    iput-object v9, v10, La1/c;->e:Ljava/lang/String;

    .line 312
    .line 313
    iput-boolean v2, v10, La1/c;->g:Z

    .line 314
    .line 315
    iput-boolean v2, v10, La1/c;->i:Z

    .line 316
    .line 317
    iput v3, v10, La1/c;->j:I

    .line 318
    .line 319
    iput v3, v10, La1/c;->k:I

    .line 320
    .line 321
    iput v3, v10, La1/c;->l:I

    .line 322
    .line 323
    iput v3, v10, La1/c;->m:I

    .line 324
    .line 325
    iput v3, v10, La1/c;->o:I

    .line 326
    .line 327
    iput-boolean v2, v10, La1/c;->p:Z

    .line 328
    .line 329
    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 330
    .line 331
    .line 332
    move-result v13

    .line 333
    if-eqz v13, :cond_10

    .line 334
    .line 335
    goto :goto_d

    .line 336
    :cond_10
    const/16 v13, 0x5b

    .line 337
    .line 338
    invoke-virtual {v4, v13}, Ljava/lang/String;->indexOf(I)I

    .line 339
    .line 340
    .line 341
    move-result v13

    .line 342
    if-eq v13, v3, :cond_12

    .line 343
    .line 344
    sget-object v14, La1/b;->c:Ljava/util/regex/Pattern;

    .line 345
    .line 346
    invoke-virtual {v4, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 347
    .line 348
    .line 349
    move-result-object v9

    .line 350
    invoke-virtual {v14, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 351
    .line 352
    .line 353
    move-result-object v9

    .line 354
    invoke-virtual {v9}, Ljava/util/regex/Matcher;->matches()Z

    .line 355
    .line 356
    .line 357
    move-result v14

    .line 358
    if-eqz v14, :cond_11

    .line 359
    .line 360
    invoke-virtual {v9, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 361
    .line 362
    .line 363
    move-result-object v9

    .line 364
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 365
    .line 366
    .line 367
    iput-object v9, v10, La1/c;->d:Ljava/lang/String;

    .line 368
    .line 369
    :cond_11
    invoke-virtual {v4, v2, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 370
    .line 371
    .line 372
    move-result-object v4

    .line 373
    :cond_12
    sget v9, LY/x;->a:I

    .line 374
    .line 375
    const-string v9, "\\."

    .line 376
    .line 377
    invoke-virtual {v4, v9, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 378
    .line 379
    .line 380
    move-result-object v4

    .line 381
    aget-object v9, v4, v2

    .line 382
    .line 383
    const/16 v13, 0x23

    .line 384
    .line 385
    invoke-virtual {v9, v13}, Ljava/lang/String;->indexOf(I)I

    .line 386
    .line 387
    .line 388
    move-result v13

    .line 389
    if-eq v13, v3, :cond_13

    .line 390
    .line 391
    invoke-virtual {v9, v2, v13}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 392
    .line 393
    .line 394
    move-result-object v14

    .line 395
    iput-object v14, v10, La1/c;->b:Ljava/lang/String;

    .line 396
    .line 397
    add-int/2addr v13, v5

    .line 398
    invoke-virtual {v9, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 399
    .line 400
    .line 401
    move-result-object v9

    .line 402
    iput-object v9, v10, La1/c;->a:Ljava/lang/String;

    .line 403
    .line 404
    goto :goto_b

    .line 405
    :cond_13
    iput-object v9, v10, La1/c;->b:Ljava/lang/String;

    .line 406
    .line 407
    :goto_b
    array-length v9, v4

    .line 408
    if-le v9, v5, :cond_15

    .line 409
    .line 410
    array-length v9, v4

    .line 411
    array-length v13, v4

    .line 412
    if-gt v9, v13, :cond_14

    .line 413
    .line 414
    const/4 v13, 0x1

    .line 415
    goto :goto_c

    .line 416
    :cond_14
    const/4 v13, 0x0

    .line 417
    :goto_c
    invoke-static {v13}, LY/l;->d(Z)V

    .line 418
    .line 419
    .line 420
    invoke-static {v4, v5, v9}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    .line 421
    .line 422
    .line 423
    move-result-object v4

    .line 424
    check-cast v4, [Ljava/lang/String;

    .line 425
    .line 426
    new-instance v9, Ljava/util/HashSet;

    .line 427
    .line 428
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 429
    .line 430
    .line 431
    move-result-object v4

    .line 432
    invoke-direct {v9, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 433
    .line 434
    .line 435
    iput-object v9, v10, La1/c;->c:Ljava/util/Set;

    .line 436
    .line 437
    :cond_15
    :goto_d
    const/4 v4, 0x0

    .line 438
    const/4 v9, 0x0

    .line 439
    :goto_e
    const-string v13, "}"

    .line 440
    .line 441
    if-nez v4, :cond_30

    .line 442
    .line 443
    iget v4, v8, LY/q;->b:I

    .line 444
    .line 445
    invoke-static {v8, v11}, La1/b;->b(LY/q;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 446
    .line 447
    .line 448
    move-result-object v9

    .line 449
    if-eqz v9, :cond_17

    .line 450
    .line 451
    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 452
    .line 453
    .line 454
    move-result v14

    .line 455
    if-eqz v14, :cond_16

    .line 456
    .line 457
    goto :goto_f

    .line 458
    :cond_16
    const/4 v14, 0x0

    .line 459
    goto :goto_10

    .line 460
    :cond_17
    :goto_f
    const/4 v14, 0x1

    .line 461
    :goto_10
    if-nez v14, :cond_2f

    .line 462
    .line 463
    invoke-virtual {v8, v4}, LY/q;->G(I)V

    .line 464
    .line 465
    .line 466
    invoke-static {v8}, La1/b;->c(LY/q;)V

    .line 467
    .line 468
    .line 469
    invoke-static {v8, v11}, La1/b;->a(LY/q;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 470
    .line 471
    .line 472
    move-result-object v4

    .line 473
    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 474
    .line 475
    .line 476
    move-result v17

    .line 477
    if-eqz v17, :cond_18

    .line 478
    .line 479
    goto/16 :goto_1a

    .line 480
    .line 481
    :cond_18
    const-string v2, ":"

    .line 482
    .line 483
    invoke-static {v8, v11}, La1/b;->b(LY/q;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 484
    .line 485
    .line 486
    move-result-object v3

    .line 487
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 488
    .line 489
    .line 490
    move-result v2

    .line 491
    if-nez v2, :cond_19

    .line 492
    .line 493
    goto/16 :goto_1a

    .line 494
    .line 495
    :cond_19
    invoke-static {v8}, La1/b;->c(LY/q;)V

    .line 496
    .line 497
    .line 498
    new-instance v2, Ljava/lang/StringBuilder;

    .line 499
    .line 500
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 501
    .line 502
    .line 503
    const/4 v3, 0x0

    .line 504
    :goto_11
    const-string v5, ";"

    .line 505
    .line 506
    if-nez v3, :cond_1d

    .line 507
    .line 508
    iget v1, v8, LY/q;->b:I

    .line 509
    .line 510
    move/from16 p3, v3

    .line 511
    .line 512
    invoke-static {v8, v11}, La1/b;->b(LY/q;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 513
    .line 514
    .line 515
    move-result-object v3

    .line 516
    if-nez v3, :cond_1a

    .line 517
    .line 518
    const/4 v1, 0x0

    .line 519
    goto :goto_13

    .line 520
    :cond_1a
    invoke-virtual {v13, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 521
    .line 522
    .line 523
    move-result v18

    .line 524
    if-nez v18, :cond_1c

    .line 525
    .line 526
    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 527
    .line 528
    .line 529
    move-result v5

    .line 530
    if-eqz v5, :cond_1b

    .line 531
    .line 532
    goto :goto_12

    .line 533
    :cond_1b
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 534
    .line 535
    .line 536
    move-object/from16 v1, p0

    .line 537
    .line 538
    move/from16 v3, p3

    .line 539
    .line 540
    goto :goto_11

    .line 541
    :cond_1c
    :goto_12
    invoke-virtual {v8, v1}, LY/q;->G(I)V

    .line 542
    .line 543
    .line 544
    const/4 v3, 0x1

    .line 545
    move-object/from16 v1, p0

    .line 546
    .line 547
    goto :goto_11

    .line 548
    :cond_1d
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 549
    .line 550
    .line 551
    move-result-object v1

    .line 552
    :goto_13
    if-eqz v1, :cond_2f

    .line 553
    .line 554
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 555
    .line 556
    .line 557
    move-result v2

    .line 558
    if-eqz v2, :cond_1e

    .line 559
    .line 560
    goto/16 :goto_1a

    .line 561
    .line 562
    :cond_1e
    iget v2, v8, LY/q;->b:I

    .line 563
    .line 564
    invoke-static {v8, v11}, La1/b;->b(LY/q;Ljava/lang/StringBuilder;)Ljava/lang/String;

    .line 565
    .line 566
    .line 567
    move-result-object v3

    .line 568
    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 569
    .line 570
    .line 571
    move-result v5

    .line 572
    if-eqz v5, :cond_1f

    .line 573
    .line 574
    goto :goto_14

    .line 575
    :cond_1f
    invoke-virtual {v13, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 576
    .line 577
    .line 578
    move-result v3

    .line 579
    if-eqz v3, :cond_2f

    .line 580
    .line 581
    invoke-virtual {v8, v2}, LY/q;->G(I)V

    .line 582
    .line 583
    .line 584
    :goto_14
    const-string v2, "color"

    .line 585
    .line 586
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 587
    .line 588
    .line 589
    move-result v2

    .line 590
    if-eqz v2, :cond_20

    .line 591
    .line 592
    const/4 v2, 0x1

    .line 593
    invoke-static {v1, v2}, LY/b;->a(Ljava/lang/String;Z)I

    .line 594
    .line 595
    .line 596
    move-result v1

    .line 597
    iput v1, v10, La1/c;->f:I

    .line 598
    .line 599
    iput-boolean v2, v10, La1/c;->g:Z

    .line 600
    .line 601
    goto/16 :goto_1a

    .line 602
    .line 603
    :cond_20
    const/4 v2, 0x1

    .line 604
    const-string v3, "background-color"

    .line 605
    .line 606
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 607
    .line 608
    .line 609
    move-result v3

    .line 610
    if-eqz v3, :cond_21

    .line 611
    .line 612
    invoke-static {v1, v2}, LY/b;->a(Ljava/lang/String;Z)I

    .line 613
    .line 614
    .line 615
    move-result v1

    .line 616
    iput v1, v10, La1/c;->h:I

    .line 617
    .line 618
    iput-boolean v2, v10, La1/c;->i:Z

    .line 619
    .line 620
    goto/16 :goto_1a

    .line 621
    .line 622
    :cond_21
    const-string v3, "ruby-position"

    .line 623
    .line 624
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 625
    .line 626
    .line 627
    move-result v3

    .line 628
    if-eqz v3, :cond_23

    .line 629
    .line 630
    const-string v3, "over"

    .line 631
    .line 632
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 633
    .line 634
    .line 635
    move-result v3

    .line 636
    if-eqz v3, :cond_22

    .line 637
    .line 638
    iput v2, v10, La1/c;->o:I

    .line 639
    .line 640
    goto/16 :goto_1a

    .line 641
    .line 642
    :cond_22
    const-string v2, "under"

    .line 643
    .line 644
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 645
    .line 646
    .line 647
    move-result v1

    .line 648
    if-eqz v1, :cond_2f

    .line 649
    .line 650
    const/4 v1, 0x2

    .line 651
    iput v1, v10, La1/c;->o:I

    .line 652
    .line 653
    goto/16 :goto_1a

    .line 654
    .line 655
    :cond_23
    const-string v2, "text-combine-upright"

    .line 656
    .line 657
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 658
    .line 659
    .line 660
    move-result v2

    .line 661
    if-eqz v2, :cond_26

    .line 662
    .line 663
    const-string v2, "all"

    .line 664
    .line 665
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 666
    .line 667
    .line 668
    move-result v2

    .line 669
    if-nez v2, :cond_25

    .line 670
    .line 671
    const-string v2, "digits"

    .line 672
    .line 673
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 674
    .line 675
    .line 676
    move-result v1

    .line 677
    if-eqz v1, :cond_24

    .line 678
    .line 679
    goto :goto_15

    .line 680
    :cond_24
    const/4 v1, 0x0

    .line 681
    goto :goto_16

    .line 682
    :cond_25
    :goto_15
    const/4 v1, 0x1

    .line 683
    :goto_16
    iput-boolean v1, v10, La1/c;->p:Z

    .line 684
    .line 685
    goto/16 :goto_1a

    .line 686
    .line 687
    :cond_26
    const-string v2, "text-decoration"

    .line 688
    .line 689
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 690
    .line 691
    .line 692
    move-result v2

    .line 693
    if-eqz v2, :cond_27

    .line 694
    .line 695
    const-string v2, "underline"

    .line 696
    .line 697
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 698
    .line 699
    .line 700
    move-result v1

    .line 701
    if-eqz v1, :cond_2f

    .line 702
    .line 703
    const/4 v1, 0x1

    .line 704
    iput v1, v10, La1/c;->j:I

    .line 705
    .line 706
    goto/16 :goto_1a

    .line 707
    .line 708
    :cond_27
    const-string v2, "font-family"

    .line 709
    .line 710
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 711
    .line 712
    .line 713
    move-result v2

    .line 714
    if-eqz v2, :cond_28

    .line 715
    .line 716
    invoke-static {v1}, Landroid/support/v4/media/session/b;->a0(Ljava/lang/String;)Ljava/lang/String;

    .line 717
    .line 718
    .line 719
    move-result-object v1

    .line 720
    iput-object v1, v10, La1/c;->e:Ljava/lang/String;

    .line 721
    .line 722
    goto/16 :goto_1a

    .line 723
    .line 724
    :cond_28
    const-string v2, "font-weight"

    .line 725
    .line 726
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 727
    .line 728
    .line 729
    move-result v2

    .line 730
    if-eqz v2, :cond_29

    .line 731
    .line 732
    const-string v2, "bold"

    .line 733
    .line 734
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 735
    .line 736
    .line 737
    move-result v1

    .line 738
    if-eqz v1, :cond_2f

    .line 739
    .line 740
    const/4 v2, 0x1

    .line 741
    iput v2, v10, La1/c;->k:I

    .line 742
    .line 743
    goto/16 :goto_1a

    .line 744
    .line 745
    :cond_29
    const/4 v2, 0x1

    .line 746
    const-string v3, "font-style"

    .line 747
    .line 748
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 749
    .line 750
    .line 751
    move-result v3

    .line 752
    if-eqz v3, :cond_2a

    .line 753
    .line 754
    const-string v3, "italic"

    .line 755
    .line 756
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 757
    .line 758
    .line 759
    move-result v1

    .line 760
    if-eqz v1, :cond_2f

    .line 761
    .line 762
    iput v2, v10, La1/c;->l:I

    .line 763
    .line 764
    goto/16 :goto_1a

    .line 765
    .line 766
    :cond_2a
    const-string v2, "font-size"

    .line 767
    .line 768
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 769
    .line 770
    .line 771
    move-result v2

    .line 772
    if-eqz v2, :cond_2f

    .line 773
    .line 774
    invoke-static {v1}, Landroid/support/v4/media/session/b;->a0(Ljava/lang/String;)Ljava/lang/String;

    .line 775
    .line 776
    .line 777
    move-result-object v2

    .line 778
    sget-object v3, La1/b;->d:Ljava/util/regex/Pattern;

    .line 779
    .line 780
    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 781
    .line 782
    .line 783
    move-result-object v2

    .line 784
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->matches()Z

    .line 785
    .line 786
    .line 787
    move-result v3

    .line 788
    if-nez v3, :cond_2b

    .line 789
    .line 790
    new-instance v2, Ljava/lang/StringBuilder;

    .line 791
    .line 792
    const-string v3, "Invalid font-size: \'"

    .line 793
    .line 794
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 795
    .line 796
    .line 797
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 798
    .line 799
    .line 800
    const-string v1, "\'."

    .line 801
    .line 802
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 803
    .line 804
    .line 805
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 806
    .line 807
    .line 808
    move-result-object v1

    .line 809
    const-string v2, "WebvttCssParser"

    .line 810
    .line 811
    invoke-static {v2, v1}, LY/l;->z(Ljava/lang/String;Ljava/lang/String;)V

    .line 812
    .line 813
    .line 814
    goto :goto_1a

    .line 815
    :cond_2b
    const/4 v1, 0x2

    .line 816
    invoke-virtual {v2, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 817
    .line 818
    .line 819
    move-result-object v3

    .line 820
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 821
    .line 822
    .line 823
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    .line 824
    .line 825
    .line 826
    move-result v1

    .line 827
    sparse-switch v1, :sswitch_data_0

    .line 828
    .line 829
    .line 830
    :goto_17
    const/4 v1, -0x1

    .line 831
    goto :goto_18

    .line 832
    :sswitch_0
    const-string v1, "px"

    .line 833
    .line 834
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 835
    .line 836
    .line 837
    move-result v1

    .line 838
    if-nez v1, :cond_2c

    .line 839
    .line 840
    goto :goto_17

    .line 841
    :cond_2c
    const/4 v1, 0x2

    .line 842
    goto :goto_18

    .line 843
    :sswitch_1
    const-string v1, "em"

    .line 844
    .line 845
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 846
    .line 847
    .line 848
    move-result v1

    .line 849
    if-nez v1, :cond_2d

    .line 850
    .line 851
    goto :goto_17

    .line 852
    :cond_2d
    const/4 v1, 0x1

    .line 853
    goto :goto_18

    .line 854
    :sswitch_2
    const-string v1, "%"

    .line 855
    .line 856
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 857
    .line 858
    .line 859
    move-result v1

    .line 860
    if-nez v1, :cond_2e

    .line 861
    .line 862
    goto :goto_17

    .line 863
    :cond_2e
    const/4 v1, 0x0

    .line 864
    :goto_18
    packed-switch v1, :pswitch_data_0

    .line 865
    .line 866
    .line 867
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 868
    .line 869
    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 870
    .line 871
    .line 872
    throw v0

    .line 873
    :pswitch_0
    const/4 v1, 0x1

    .line 874
    iput v1, v10, La1/c;->m:I

    .line 875
    .line 876
    goto :goto_19

    .line 877
    :pswitch_1
    const/4 v1, 0x1

    .line 878
    const/4 v3, 0x2

    .line 879
    iput v3, v10, La1/c;->m:I

    .line 880
    .line 881
    goto :goto_19

    .line 882
    :pswitch_2
    const/4 v1, 0x1

    .line 883
    const/4 v3, 0x3

    .line 884
    iput v3, v10, La1/c;->m:I

    .line 885
    .line 886
    :goto_19
    invoke-virtual {v2, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 887
    .line 888
    .line 889
    move-result-object v2

    .line 890
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 891
    .line 892
    .line 893
    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 894
    .line 895
    .line 896
    move-result v1

    .line 897
    iput v1, v10, La1/c;->n:F

    .line 898
    .line 899
    :cond_2f
    :goto_1a
    move-object/from16 v1, p0

    .line 900
    .line 901
    move v4, v14

    .line 902
    const/4 v2, 0x0

    .line 903
    const/4 v3, -0x1

    .line 904
    const/4 v5, 0x1

    .line 905
    goto/16 :goto_e

    .line 906
    .line 907
    :cond_30
    invoke-virtual {v13, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 908
    .line 909
    .line 910
    move-result v1

    .line 911
    if-eqz v1, :cond_31

    .line 912
    .line 913
    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 914
    .line 915
    .line 916
    :cond_31
    move-object/from16 v1, p0

    .line 917
    .line 918
    const/4 v2, 0x0

    .line 919
    const/4 v3, -0x1

    .line 920
    const/4 v4, 0x2

    .line 921
    const/4 v5, 0x1

    .line 922
    const/4 v9, 0x0

    .line 923
    goto/16 :goto_5

    .line 924
    .line 925
    :cond_32
    :goto_1b
    invoke-virtual {v0, v12}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 926
    .line 927
    .line 928
    :cond_33
    :goto_1c
    move-object/from16 v1, p0

    .line 929
    .line 930
    const/4 v2, 0x0

    .line 931
    const/4 v3, -0x1

    .line 932
    const/4 v4, 0x2

    .line 933
    const/4 v5, 0x1

    .line 934
    goto/16 :goto_1

    .line 935
    .line 936
    :cond_34
    move-object/from16 v1, p0

    .line 937
    .line 938
    goto/16 :goto_4

    .line 939
    .line 940
    :cond_35
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 941
    .line 942
    const-string v1, "A style block was found after the first cue."

    .line 943
    .line 944
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 945
    .line 946
    .line 947
    throw v0

    .line 948
    :cond_36
    const/4 v1, 0x3

    .line 949
    if-ne v8, v1, :cond_33

    .line 950
    .line 951
    sget-object v1, La1/i;->a:Ljava/util/regex/Pattern;

    .line 952
    .line 953
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 954
    .line 955
    invoke-virtual {v7, v1}, LY/q;->i(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 956
    .line 957
    .line 958
    move-result-object v2

    .line 959
    if-nez v2, :cond_37

    .line 960
    .line 961
    const/4 v9, 0x0

    .line 962
    goto :goto_1d

    .line 963
    :cond_37
    sget-object v3, La1/i;->a:Ljava/util/regex/Pattern;

    .line 964
    .line 965
    invoke-virtual {v3, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 966
    .line 967
    .line 968
    move-result-object v4

    .line 969
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->matches()Z

    .line 970
    .line 971
    .line 972
    move-result v5

    .line 973
    if-eqz v5, :cond_38

    .line 974
    .line 975
    const/4 v5, 0x0

    .line 976
    invoke-static {v5, v4, v7, v0}, La1/i;->d(Ljava/lang/String;Ljava/util/regex/Matcher;LY/q;Ljava/util/ArrayList;)La1/d;

    .line 977
    .line 978
    .line 979
    move-result-object v9

    .line 980
    goto :goto_1d

    .line 981
    :cond_38
    const/4 v5, 0x0

    .line 982
    invoke-virtual {v7, v1}, LY/q;->i(Ljava/nio/charset/Charset;)Ljava/lang/String;

    .line 983
    .line 984
    .line 985
    move-result-object v1

    .line 986
    if-nez v1, :cond_3a

    .line 987
    .line 988
    :cond_39
    move-object v9, v5

    .line 989
    goto :goto_1d

    .line 990
    :cond_3a
    invoke-virtual {v3, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 991
    .line 992
    .line 993
    move-result-object v1

    .line 994
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    .line 995
    .line 996
    .line 997
    move-result v3

    .line 998
    if-eqz v3, :cond_39

    .line 999
    .line 1000
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 1001
    .line 1002
    .line 1003
    move-result-object v2

    .line 1004
    invoke-static {v2, v1, v7, v0}, La1/i;->d(Ljava/lang/String;Ljava/util/regex/Matcher;LY/q;Ljava/util/ArrayList;)La1/d;

    .line 1005
    .line 1006
    .line 1007
    move-result-object v9

    .line 1008
    :goto_1d
    if-eqz v9, :cond_33

    .line 1009
    .line 1010
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1011
    .line 1012
    .line 1013
    goto :goto_1c

    .line 1014
    :cond_3b
    new-instance v0, LE/o;

    .line 1015
    .line 1016
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 1017
    .line 1018
    .line 1019
    new-instance v1, Ljava/util/ArrayList;

    .line 1020
    .line 1021
    invoke-direct {v1, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1022
    .line 1023
    .line 1024
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 1025
    .line 1026
    .line 1027
    move-result-object v1

    .line 1028
    iput-object v1, v0, LE/o;->g:Ljava/lang/Object;

    .line 1029
    .line 1030
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 1031
    .line 1032
    .line 1033
    move-result v1

    .line 1034
    const/4 v2, 0x2

    .line 1035
    mul-int/lit8 v1, v1, 0x2

    .line 1036
    .line 1037
    new-array v1, v1, [J

    .line 1038
    .line 1039
    iput-object v1, v0, LE/o;->h:Ljava/lang/Object;

    .line 1040
    .line 1041
    const/4 v1, 0x0

    .line 1042
    :goto_1e
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 1043
    .line 1044
    .line 1045
    move-result v3

    .line 1046
    if-ge v1, v3, :cond_3c

    .line 1047
    .line 1048
    invoke-virtual {v6, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1049
    .line 1050
    .line 1051
    move-result-object v3

    .line 1052
    check-cast v3, La1/d;

    .line 1053
    .line 1054
    mul-int/lit8 v4, v1, 0x2

    .line 1055
    .line 1056
    iget-object v5, v0, LE/o;->h:Ljava/lang/Object;

    .line 1057
    .line 1058
    check-cast v5, [J

    .line 1059
    .line 1060
    iget-wide v7, v3, La1/d;->b:J

    .line 1061
    .line 1062
    aput-wide v7, v5, v4

    .line 1063
    .line 1064
    const/4 v7, 0x1

    .line 1065
    add-int/2addr v4, v7

    .line 1066
    iget-wide v8, v3, La1/d;->c:J

    .line 1067
    .line 1068
    aput-wide v8, v5, v4

    .line 1069
    .line 1070
    add-int/2addr v1, v7

    .line 1071
    goto :goto_1e

    .line 1072
    :cond_3c
    iget-object v1, v0, LE/o;->h:Ljava/lang/Object;

    .line 1073
    .line 1074
    check-cast v1, [J

    .line 1075
    .line 1076
    array-length v2, v1

    .line 1077
    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([JI)[J

    .line 1078
    .line 1079
    .line 1080
    move-result-object v1

    .line 1081
    iput-object v1, v0, LE/o;->i:Ljava/lang/Object;

    .line 1082
    .line 1083
    invoke-static {v1}, Ljava/util/Arrays;->sort([J)V

    .line 1084
    .line 1085
    .line 1086
    move-object/from16 v1, p4

    .line 1087
    .line 1088
    move-object/from16 v2, p5

    .line 1089
    .line 1090
    invoke-static {v0, v1, v2}, Landroid/support/v4/media/session/b;->Z(LS0/d;LS0/i;LY/c;)V

    .line 1091
    .line 1092
    .line 1093
    return-void

    .line 1094
    :catch_0
    move-exception v0

    .line 1095
    move-object v1, v0

    .line 1096
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 1097
    .line 1098
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    .line 1099
    .line 1100
    .line 1101
    throw v0

    .line 1102
    nop

    :sswitch_data_0
    .sparse-switch
        0x25 -> :sswitch_2
        0xca8 -> :sswitch_1
        0xe08 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public synthetic C(Lh/M;)Z
    .locals 0

    .line 1
    const/4 p1, 0x0

    return p1
.end method

.method public D(Lh1/U;LE/t;)V
    .locals 2

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lq/i;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lq/i;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    check-cast v1, Lh1/c0;

    .line 10
    .line 11
    if-nez v1, :cond_0

    .line 12
    .line 13
    invoke-static {}, Lh1/c0;->a()Lh1/c0;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-virtual {v0, p1, v1}, Lq/i;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    :cond_0
    iput-object p2, v1, Lh1/c0;->c:LE/t;

    .line 21
    .line 22
    iget p1, v1, Lh1/c0;->a:I

    .line 23
    .line 24
    or-int/lit8 p1, p1, 0x8

    .line 25
    .line 26
    iput p1, v1, Lh1/c0;->a:I

    .line 27
    .line 28
    return-void
.end method

.method public bridge synthetic E(Le0/d;)Lk0/l;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, LB/c;->H(Le0/d;)Lk0/d;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    return-object p1
.end method

.method public F()V
    .locals 2

    .line 1
    iget v0, p0, LB/c;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, [I

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    const/4 v1, -0x1

    .line 13
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    .line 14
    .line 15
    .line 16
    :cond_0
    const/4 v0, 0x0

    .line 17
    iput-object v0, p0, LB/c;->i:Ljava/lang/Object;

    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_0
    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 22
    .line 23
    iput-object v0, p0, LB/c;->i:Ljava/lang/Object;

    .line 24
    .line 25
    return-void

    .line 26
    nop

    .line 27
    :pswitch_data_0
    .packed-switch 0xd
        :pswitch_0
    .end packed-switch
.end method

.method public G(JLY/q;)V
    .locals 4

    .line 1
    invoke-virtual {p3}, LY/q;->a()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/16 v1, 0x9

    .line 6
    .line 7
    if-ge v0, v1, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    invoke-virtual {p3}, LY/q;->h()I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    invoke-virtual {p3}, LY/q;->h()I

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    invoke-virtual {p3}, LY/q;->u()I

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    const/16 v3, 0x1b2

    .line 23
    .line 24
    if-ne v0, v3, :cond_1

    .line 25
    .line 26
    const v0, 0x47413934

    .line 27
    .line 28
    .line 29
    if-ne v1, v0, :cond_1

    .line 30
    .line 31
    const/4 v0, 0x3

    .line 32
    if-ne v2, v0, :cond_1

    .line 33
    .line 34
    iget-object v0, p0, LB/c;->i:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v0, [Lv0/F;

    .line 37
    .line 38
    invoke-static {p1, p2, p3, v0}, Lv0/b;->e(JLY/q;[Lv0/F;)V

    .line 39
    .line 40
    .line 41
    :cond_1
    return-void
.end method

.method public H(Le0/d;)Lk0/d;
    .locals 6

    .line 1
    const-string v0, "createCodec:"

    .line 2
    .line 3
    iget-object v1, p1, Le0/d;->b:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Lk0/o;

    .line 6
    .line 7
    iget-object v1, v1, Lk0/o;->a:Ljava/lang/String;

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    :try_start_0
    new-instance v3, Ljava/lang/StringBuilder;

    .line 11
    .line 12
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    invoke-static {v1}, Landroid/media/MediaCodec;->createByCodecName(Ljava/lang/String;)Landroid/media/MediaCodec;

    .line 26
    .line 27
    .line 28
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 29
    :try_start_1
    new-instance v1, Lk0/f;

    .line 30
    .line 31
    iget-object v3, p0, LB/c;->i:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast v3, Lk0/c;

    .line 34
    .line 35
    invoke-virtual {v3}, Lk0/c;->get()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    check-cast v3, Landroid/os/HandlerThread;

    .line 40
    .line 41
    invoke-direct {v1, v0, v3}, Lk0/f;-><init>(Landroid/media/MediaCodec;Landroid/os/HandlerThread;)V

    .line 42
    .line 43
    .line 44
    new-instance v3, Lk0/d;

    .line 45
    .line 46
    iget-object v4, p0, LB/c;->h:Ljava/lang/Object;

    .line 47
    .line 48
    check-cast v4, Lk0/c;

    .line 49
    .line 50
    invoke-virtual {v4}, Lk0/c;->get()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v4

    .line 54
    check-cast v4, Landroid/os/HandlerThread;

    .line 55
    .line 56
    iget-object v5, p1, Le0/d;->g:Ljava/lang/Object;

    .line 57
    .line 58
    check-cast v5, LE/o;

    .line 59
    .line 60
    invoke-direct {v3, v0, v4, v1, v5}, Lk0/d;-><init>(Landroid/media/MediaCodec;Landroid/os/HandlerThread;Lk0/m;LE/o;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 61
    .line 62
    .line 63
    :try_start_2
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 64
    .line 65
    .line 66
    iget-object v1, p1, Le0/d;->e:Ljava/lang/Object;

    .line 67
    .line 68
    check-cast v1, Landroid/view/Surface;

    .line 69
    .line 70
    if-nez v1, :cond_0

    .line 71
    .line 72
    iget-object v2, p1, Le0/d;->b:Ljava/lang/Object;

    .line 73
    .line 74
    check-cast v2, Lk0/o;

    .line 75
    .line 76
    iget-boolean v2, v2, Lk0/o;->h:Z

    .line 77
    .line 78
    if-eqz v2, :cond_0

    .line 79
    .line 80
    sget v2, LY/x;->a:I

    .line 81
    .line 82
    const/16 v4, 0x23

    .line 83
    .line 84
    if-lt v2, v4, :cond_0

    .line 85
    .line 86
    const/16 v2, 0x8

    .line 87
    .line 88
    goto :goto_0

    .line 89
    :catch_0
    move-exception p1

    .line 90
    move-object v2, v3

    .line 91
    goto :goto_1

    .line 92
    :cond_0
    const/4 v2, 0x0

    .line 93
    :goto_0
    iget-object v4, p1, Le0/d;->c:Ljava/lang/Object;

    .line 94
    .line 95
    check-cast v4, Landroid/media/MediaFormat;

    .line 96
    .line 97
    iget-object p1, p1, Le0/d;->f:Ljava/lang/Object;

    .line 98
    .line 99
    check-cast p1, Landroid/media/MediaCrypto;

    .line 100
    .line 101
    invoke-static {v3, v4, v1, p1, v2}, Lk0/d;->c(Lk0/d;Landroid/media/MediaFormat;Landroid/view/Surface;Landroid/media/MediaCrypto;I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 102
    .line 103
    .line 104
    return-object v3

    .line 105
    :catch_1
    move-exception p1

    .line 106
    goto :goto_1

    .line 107
    :catch_2
    move-exception p1

    .line 108
    move-object v0, v2

    .line 109
    :goto_1
    if-nez v2, :cond_1

    .line 110
    .line 111
    if-eqz v0, :cond_2

    .line 112
    .line 113
    invoke-virtual {v0}, Landroid/media/MediaCodec;->release()V

    .line 114
    .line 115
    .line 116
    goto :goto_2

    .line 117
    :cond_1
    invoke-virtual {v2}, Lk0/d;->a()V

    .line 118
    .line 119
    .line 120
    :cond_2
    :goto_2
    throw p1
.end method

.method public I(Lv0/p;Lb1/F;)V
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x0

    .line 3
    :goto_0
    iget-object v2, p0, LB/c;->i:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v2, [Lv0/F;

    .line 6
    .line 7
    array-length v3, v2

    .line 8
    if-ge v1, v3, :cond_2

    .line 9
    .line 10
    invoke-virtual {p2}, Lb1/F;->a()V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p2}, Lb1/F;->b()V

    .line 14
    .line 15
    .line 16
    iget v3, p2, Lb1/F;->d:I

    .line 17
    .line 18
    const/4 v4, 0x3

    .line 19
    invoke-interface {p1, v3, v4}, Lv0/p;->s(II)Lv0/F;

    .line 20
    .line 21
    .line 22
    move-result-object v3

    .line 23
    iget-object v4, p0, LB/c;->h:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v4, Ljava/util/List;

    .line 26
    .line 27
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v4

    .line 31
    check-cast v4, LV/o;

    .line 32
    .line 33
    iget-object v5, v4, LV/o;->n:Ljava/lang/String;

    .line 34
    .line 35
    const-string v6, "application/cea-608"

    .line 36
    .line 37
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    if-nez v6, :cond_1

    .line 42
    .line 43
    const-string v6, "application/cea-708"

    .line 44
    .line 45
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result v6

    .line 49
    if-eqz v6, :cond_0

    .line 50
    .line 51
    goto :goto_1

    .line 52
    :cond_0
    const/4 v6, 0x0

    .line 53
    goto :goto_2

    .line 54
    :cond_1
    :goto_1
    const/4 v6, 0x1

    .line 55
    :goto_2
    new-instance v7, Ljava/lang/StringBuilder;

    .line 56
    .line 57
    const-string v8, "Invalid closed caption MIME type provided: "

    .line 58
    .line 59
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v7

    .line 69
    invoke-static {v7, v6}, LY/l;->c(Ljava/lang/String;Z)V

    .line 70
    .line 71
    .line 72
    new-instance v6, LV/n;

    .line 73
    .line 74
    invoke-direct {v6}, LV/n;-><init>()V

    .line 75
    .line 76
    .line 77
    invoke-virtual {p2}, Lb1/F;->b()V

    .line 78
    .line 79
    .line 80
    iget-object v7, p2, Lb1/F;->e:Ljava/lang/String;

    .line 81
    .line 82
    iput-object v7, v6, LV/n;->a:Ljava/lang/String;

    .line 83
    .line 84
    invoke-static {v5}, LV/F;->l(Ljava/lang/String;)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v5

    .line 88
    iput-object v5, v6, LV/n;->m:Ljava/lang/String;

    .line 89
    .line 90
    iget v5, v4, LV/o;->e:I

    .line 91
    .line 92
    iput v5, v6, LV/n;->e:I

    .line 93
    .line 94
    iget-object v5, v4, LV/o;->d:Ljava/lang/String;

    .line 95
    .line 96
    iput-object v5, v6, LV/n;->d:Ljava/lang/String;

    .line 97
    .line 98
    iget v5, v4, LV/o;->H:I

    .line 99
    .line 100
    iput v5, v6, LV/n;->G:I

    .line 101
    .line 102
    iget-object v4, v4, LV/o;->q:Ljava/util/List;

    .line 103
    .line 104
    iput-object v4, v6, LV/n;->p:Ljava/util/List;

    .line 105
    .line 106
    new-instance v4, LV/o;

    .line 107
    .line 108
    invoke-direct {v4, v6}, LV/o;-><init>(LV/n;)V

    .line 109
    .line 110
    .line 111
    invoke-interface {v3, v4}, Lv0/F;->b(LV/o;)V

    .line 112
    .line 113
    .line 114
    aput-object v3, v2, v1

    .line 115
    .line 116
    add-int/lit8 v1, v1, 0x1

    .line 117
    .line 118
    goto :goto_0

    .line 119
    :cond_2
    return-void
.end method

.method public J(I)V
    .locals 4

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, [I

    .line 4
    .line 5
    const/4 v1, -0x1

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    const/16 v0, 0xa

    .line 9
    .line 10
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    add-int/lit8 p1, p1, 0x1

    .line 15
    .line 16
    new-array p1, p1, [I

    .line 17
    .line 18
    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 19
    .line 20
    invoke-static {p1, v1}, Ljava/util/Arrays;->fill([II)V

    .line 21
    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_0
    array-length v2, v0

    .line 25
    if-lt p1, v2, :cond_2

    .line 26
    .line 27
    array-length v2, v0

    .line 28
    :goto_0
    if-gt v2, p1, :cond_1

    .line 29
    .line 30
    mul-int/lit8 v2, v2, 0x2

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_1
    new-array p1, v2, [I

    .line 34
    .line 35
    iput-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 36
    .line 37
    array-length v2, v0

    .line 38
    const/4 v3, 0x0

    .line 39
    invoke-static {v0, v3, p1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 40
    .line 41
    .line 42
    iget-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 43
    .line 44
    check-cast p1, [I

    .line 45
    .line 46
    array-length v0, v0

    .line 47
    array-length v2, p1

    .line 48
    invoke-static {p1, v0, v2, v1}, Ljava/util/Arrays;->fill([IIII)V

    .line 49
    .line 50
    .line 51
    :cond_2
    :goto_1
    return-void
.end method

.method public K(IIII)Landroid/view/View;
    .locals 9

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lh1/D;

    .line 4
    .line 5
    invoke-virtual {v0}, Lh1/D;->d()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    invoke-virtual {v0}, Lh1/D;->c()I

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    if-le p2, p1, :cond_0

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 v3, -0x1

    .line 18
    :goto_0
    const/4 v4, 0x0

    .line 19
    :goto_1
    if-eq p1, p2, :cond_3

    .line 20
    .line 21
    iget v5, v0, Lh1/D;->a:I

    .line 22
    .line 23
    packed-switch v5, :pswitch_data_0

    .line 24
    .line 25
    .line 26
    iget-object v5, v0, Lh1/D;->b:Lh1/F;

    .line 27
    .line 28
    invoke-virtual {v5, p1}, Lh1/F;->t(I)Landroid/view/View;

    .line 29
    .line 30
    .line 31
    move-result-object v5

    .line 32
    goto :goto_2

    .line 33
    :pswitch_0
    iget-object v5, v0, Lh1/D;->b:Lh1/F;

    .line 34
    .line 35
    invoke-virtual {v5, p1}, Lh1/F;->t(I)Landroid/view/View;

    .line 36
    .line 37
    .line 38
    move-result-object v5

    .line 39
    :goto_2
    invoke-virtual {v0, v5}, Lh1/D;->b(Landroid/view/View;)I

    .line 40
    .line 41
    .line 42
    move-result v6

    .line 43
    invoke-virtual {v0, v5}, Lh1/D;->a(Landroid/view/View;)I

    .line 44
    .line 45
    .line 46
    move-result v7

    .line 47
    iget-object v8, p0, LB/c;->i:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast v8, LW0/a;

    .line 50
    .line 51
    iput v1, v8, LW0/a;->b:I

    .line 52
    .line 53
    iput v2, v8, LW0/a;->c:I

    .line 54
    .line 55
    iput v6, v8, LW0/a;->d:I

    .line 56
    .line 57
    iput v7, v8, LW0/a;->e:I

    .line 58
    .line 59
    if-eqz p3, :cond_1

    .line 60
    .line 61
    iput p3, v8, LW0/a;->a:I

    .line 62
    .line 63
    invoke-virtual {v8}, LW0/a;->a()Z

    .line 64
    .line 65
    .line 66
    move-result v6

    .line 67
    if-eqz v6, :cond_1

    .line 68
    .line 69
    return-object v5

    .line 70
    :cond_1
    if-eqz p4, :cond_2

    .line 71
    .line 72
    iput p4, v8, LW0/a;->a:I

    .line 73
    .line 74
    invoke-virtual {v8}, LW0/a;->a()Z

    .line 75
    .line 76
    .line 77
    move-result v6

    .line 78
    if-eqz v6, :cond_2

    .line 79
    .line 80
    move-object v4, v5

    .line 81
    :cond_2
    add-int/2addr p1, v3

    .line 82
    goto :goto_1

    .line 83
    :cond_3
    return-object v4

    .line 84
    nop

    .line 85
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public varargs L([Ljava/lang/Object;)Lv0/n;
    .locals 4

    .line 1
    iget-object v0, p0, LB/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4
    .line 5
    monitor-enter v0

    .line 6
    :try_start_0
    iget-object v1, p0, LB/c;->i:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 9
    .line 10
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 18
    :goto_0
    move-object v1, v2

    .line 19
    goto :goto_1

    .line 20
    :catchall_0
    move-exception p1

    .line 21
    goto :goto_2

    .line 22
    :cond_0
    :try_start_1
    iget-object v1, p0, LB/c;->h:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v1, Li0/a;

    .line 25
    .line 26
    invoke-virtual {v1}, Li0/a;->c()Ljava/lang/reflect/Constructor;

    .line 27
    .line 28
    .line 29
    move-result-object v1
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 30
    :try_start_2
    monitor-exit v0

    .line 31
    goto :goto_1

    .line 32
    :catch_0
    move-exception p1

    .line 33
    new-instance v1, Ljava/lang/RuntimeException;

    .line 34
    .line 35
    const-string v2, "Error instantiating extension"

    .line 36
    .line 37
    invoke-direct {v1, v2, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 38
    .line 39
    .line 40
    throw v1

    .line 41
    :catch_1
    iget-object v1, p0, LB/c;->i:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 44
    .line 45
    const/4 v3, 0x1

    .line 46
    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 47
    .line 48
    .line 49
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 50
    goto :goto_0

    .line 51
    :goto_1
    if-nez v1, :cond_1

    .line 52
    .line 53
    return-object v2

    .line 54
    :cond_1
    :try_start_3
    invoke-virtual {v1, p1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    check-cast p1, Lv0/n;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 59
    .line 60
    return-object p1

    .line 61
    :catch_2
    move-exception p1

    .line 62
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 63
    .line 64
    const-string v1, "Unexpected error creating extractor"

    .line 65
    .line 66
    invoke-direct {v0, v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 67
    .line 68
    .line 69
    throw v0

    .line 70
    :goto_2
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 71
    throw p1
.end method

.method public declared-synchronized M()Ljava/util/Map;
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, LB/c;->i:Ljava/lang/Object;

    .line 3
    .line 4
    check-cast v0, Ljava/util/Map;

    .line 5
    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance v0, Ljava/util/HashMap;

    .line 9
    .line 10
    iget-object v1, p0, LB/c;->h:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v1, Ljava/util/HashMap;

    .line 13
    .line 14
    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 15
    .line 16
    .line 17
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    iput-object v0, p0, LB/c;->i:Ljava/lang/Object;

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :catchall_0
    move-exception v0

    .line 25
    goto :goto_1

    .line 26
    :cond_0
    :goto_0
    iget-object v0, p0, LB/c;->i:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v0, Ljava/util/Map;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    .line 30
    monitor-exit p0

    .line 31
    return-object v0

    .line 32
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 33
    throw v0
.end method

.method public O()V
    .locals 1

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/util/SparseIntArray;

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clear()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public P(Landroid/view/View;)Z
    .locals 4

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lh1/D;

    .line 4
    .line 5
    invoke-virtual {v0}, Lh1/D;->d()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    invoke-virtual {v0}, Lh1/D;->c()I

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    invoke-virtual {v0, p1}, Lh1/D;->b(Landroid/view/View;)I

    .line 14
    .line 15
    .line 16
    move-result v3

    .line 17
    invoke-virtual {v0, p1}, Lh1/D;->a(Landroid/view/View;)I

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    iget-object v0, p0, LB/c;->i:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast v0, LW0/a;

    .line 24
    .line 25
    iput v1, v0, LW0/a;->b:I

    .line 26
    .line 27
    iput v2, v0, LW0/a;->c:I

    .line 28
    .line 29
    iput v3, v0, LW0/a;->d:I

    .line 30
    .line 31
    iput p1, v0, LW0/a;->e:I

    .line 32
    .line 33
    const/16 p1, 0x6003

    .line 34
    .line 35
    iput p1, v0, LW0/a;->a:I

    .line 36
    .line 37
    invoke-virtual {v0}, LW0/a;->a()Z

    .line 38
    .line 39
    .line 40
    move-result p1

    .line 41
    return p1
.end method

.method public Q(II)V
    .locals 3

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, [I

    .line 4
    .line 5
    if-eqz v0, :cond_3

    .line 6
    .line 7
    array-length v0, v0

    .line 8
    if-lt p1, v0, :cond_0

    .line 9
    .line 10
    goto :goto_2

    .line 11
    :cond_0
    add-int v0, p1, p2

    .line 12
    .line 13
    invoke-virtual {p0, v0}, LB/c;->J(I)V

    .line 14
    .line 15
    .line 16
    iget-object v1, p0, LB/c;->h:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v1, [I

    .line 19
    .line 20
    array-length v2, v1

    .line 21
    sub-int/2addr v2, p1

    .line 22
    sub-int/2addr v2, p2

    .line 23
    invoke-static {v1, p1, v1, v0, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 24
    .line 25
    .line 26
    iget-object v1, p0, LB/c;->h:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v1, [I

    .line 29
    .line 30
    const/4 v2, -0x1

    .line 31
    invoke-static {v1, p1, v0, v2}, Ljava/util/Arrays;->fill([IIII)V

    .line 32
    .line 33
    .line 34
    iget-object v0, p0, LB/c;->i:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v0, Ljava/util/ArrayList;

    .line 37
    .line 38
    if-nez v0, :cond_1

    .line 39
    .line 40
    goto :goto_2

    .line 41
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    add-int/lit8 v0, v0, -0x1

    .line 46
    .line 47
    :goto_0
    if-ltz v0, :cond_3

    .line 48
    .line 49
    iget-object v1, p0, LB/c;->i:Ljava/lang/Object;

    .line 50
    .line 51
    check-cast v1, Ljava/util/ArrayList;

    .line 52
    .line 53
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    check-cast v1, Lh1/Z;

    .line 58
    .line 59
    iget v2, v1, Lh1/Z;->g:I

    .line 60
    .line 61
    if-ge v2, p1, :cond_2

    .line 62
    .line 63
    goto :goto_1

    .line 64
    :cond_2
    add-int/2addr v2, p2

    .line 65
    iput v2, v1, Lh1/Z;->g:I

    .line 66
    .line 67
    :goto_1
    add-int/lit8 v0, v0, -0x1

    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_3
    :goto_2
    return-void
.end method

.method public R(II)V
    .locals 5

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, [I

    .line 4
    .line 5
    if-eqz v0, :cond_4

    .line 6
    .line 7
    array-length v0, v0

    .line 8
    if-lt p1, v0, :cond_0

    .line 9
    .line 10
    goto :goto_2

    .line 11
    :cond_0
    add-int v0, p1, p2

    .line 12
    .line 13
    invoke-virtual {p0, v0}, LB/c;->J(I)V

    .line 14
    .line 15
    .line 16
    iget-object v1, p0, LB/c;->h:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v1, [I

    .line 19
    .line 20
    array-length v2, v1

    .line 21
    sub-int/2addr v2, p1

    .line 22
    sub-int/2addr v2, p2

    .line 23
    invoke-static {v1, v0, v1, p1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 24
    .line 25
    .line 26
    iget-object v1, p0, LB/c;->h:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v1, [I

    .line 29
    .line 30
    array-length v2, v1

    .line 31
    sub-int/2addr v2, p2

    .line 32
    array-length v3, v1

    .line 33
    const/4 v4, -0x1

    .line 34
    invoke-static {v1, v2, v3, v4}, Ljava/util/Arrays;->fill([IIII)V

    .line 35
    .line 36
    .line 37
    iget-object v1, p0, LB/c;->i:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast v1, Ljava/util/ArrayList;

    .line 40
    .line 41
    if-nez v1, :cond_1

    .line 42
    .line 43
    goto :goto_2

    .line 44
    :cond_1
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 45
    .line 46
    .line 47
    move-result v1

    .line 48
    add-int/lit8 v1, v1, -0x1

    .line 49
    .line 50
    :goto_0
    if-ltz v1, :cond_4

    .line 51
    .line 52
    iget-object v2, p0, LB/c;->i:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast v2, Ljava/util/ArrayList;

    .line 55
    .line 56
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    check-cast v2, Lh1/Z;

    .line 61
    .line 62
    iget v3, v2, Lh1/Z;->g:I

    .line 63
    .line 64
    if-ge v3, p1, :cond_2

    .line 65
    .line 66
    goto :goto_1

    .line 67
    :cond_2
    if-ge v3, v0, :cond_3

    .line 68
    .line 69
    iget-object v2, p0, LB/c;->i:Ljava/lang/Object;

    .line 70
    .line 71
    check-cast v2, Ljava/util/ArrayList;

    .line 72
    .line 73
    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    goto :goto_1

    .line 77
    :cond_3
    sub-int/2addr v3, p2

    .line 78
    iput v3, v2, Lh1/Z;->g:I

    .line 79
    .line 80
    :goto_1
    add-int/lit8 v1, v1, -0x1

    .line 81
    .line 82
    goto :goto_0

    .line 83
    :cond_4
    :goto_2
    return-void
.end method

.method public S(Ll/a;)V
    .locals 3

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, LM/v;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, LM/v;->f(Ll/a;)Ll/e;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    iget-object v0, v0, LM/v;->g:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Landroid/view/ActionMode$Callback;

    .line 12
    .line 13
    invoke-interface {v0, p1}, Landroid/view/ActionMode$Callback;->onDestroyActionMode(Landroid/view/ActionMode;)V

    .line 14
    .line 15
    .line 16
    iget-object p1, p0, LB/c;->i:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast p1, Lh/D;

    .line 19
    .line 20
    iget-object v0, p1, Lh/D;->C:Landroid/widget/PopupWindow;

    .line 21
    .line 22
    if-eqz v0, :cond_0

    .line 23
    .line 24
    iget-object v0, p1, Lh/D;->r:Landroid/view/Window;

    .line 25
    .line 26
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    iget-object v1, p1, Lh/D;->D:Lh/s;

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 33
    .line 34
    .line 35
    :cond_0
    iget-object v0, p1, Lh/D;->B:Landroidx/appcompat/widget/ActionBarContextView;

    .line 36
    .line 37
    if-eqz v0, :cond_2

    .line 38
    .line 39
    iget-object v0, p1, Lh/D;->E:LE/h0;

    .line 40
    .line 41
    if-eqz v0, :cond_1

    .line 42
    .line 43
    invoke-virtual {v0}, LE/h0;->b()V

    .line 44
    .line 45
    .line 46
    :cond_1
    iget-object v0, p1, Lh/D;->B:Landroidx/appcompat/widget/ActionBarContextView;

    .line 47
    .line 48
    invoke-static {v0}, LE/Y;->a(Landroid/view/View;)LE/h0;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    const/4 v1, 0x0

    .line 53
    invoke-virtual {v0, v1}, LE/h0;->a(F)V

    .line 54
    .line 55
    .line 56
    iput-object v0, p1, Lh/D;->E:LE/h0;

    .line 57
    .line 58
    new-instance v1, Lh/u;

    .line 59
    .line 60
    const/4 v2, 0x2

    .line 61
    invoke-direct {v1, v2, p0}, Lh/u;-><init>(ILjava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0, v1}, LE/h0;->d(LE/i0;)V

    .line 65
    .line 66
    .line 67
    :cond_2
    const/4 v0, 0x0

    .line 68
    iput-object v0, p1, Lh/D;->A:Ll/a;

    .line 69
    .line 70
    iget-object v0, p1, Lh/D;->G:Landroid/view/ViewGroup;

    .line 71
    .line 72
    sget-object v1, LE/Y;->a:Ljava/util/WeakHashMap;

    .line 73
    .line 74
    invoke-static {v0}, LE/K;->c(Landroid/view/View;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {p1}, Lh/D;->I()V

    .line 78
    .line 79
    .line 80
    return-void
.end method

.method public T(Ll/a;Lm/n;)Z
    .locals 4

    .line 1
    iget-object v0, p0, LB/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lh/D;

    .line 4
    .line 5
    iget-object v0, v0, Lh/D;->G:Landroid/view/ViewGroup;

    .line 6
    .line 7
    sget-object v1, LE/Y;->a:Ljava/util/WeakHashMap;

    .line 8
    .line 9
    invoke-static {v0}, LE/K;->c(Landroid/view/View;)V

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v0, LM/v;

    .line 15
    .line 16
    invoke-virtual {v0, p1}, LM/v;->f(Ll/a;)Ll/e;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    iget-object v1, v0, LM/v;->j:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v1, Lq/i;

    .line 23
    .line 24
    invoke-virtual {v1, p2}, Lq/i;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Landroid/view/Menu;

    .line 29
    .line 30
    if-nez v2, :cond_0

    .line 31
    .line 32
    new-instance v2, Lm/C;

    .line 33
    .line 34
    iget-object v3, v0, LM/v;->h:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v3, Landroid/content/Context;

    .line 37
    .line 38
    invoke-direct {v2, v3, p2}, Lm/C;-><init>(Landroid/content/Context;Lm/n;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v1, p2, v2}, Lq/i;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    :cond_0
    iget-object p2, v0, LM/v;->g:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast p2, Landroid/view/ActionMode$Callback;

    .line 47
    .line 48
    invoke-interface {p2, p1, v2}, Landroid/view/ActionMode$Callback;->onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    return p1
.end method

.method public U(LB/j;)V
    .locals 4

    .line 1
    iget v0, p1, LB/j;->b:I

    .line 2
    .line 3
    iget-object v1, p0, LB/c;->i:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Landroid/os/Handler;

    .line 6
    .line 7
    iget-object v2, p0, LB/c;->h:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v2, Lh/M;

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    new-instance v0, LB/a;

    .line 14
    .line 15
    iget-object p1, p1, LB/j;->a:Landroid/graphics/Typeface;

    .line 16
    .line 17
    const/4 v3, 0x0

    .line 18
    invoke-direct {v0, v2, v3, p1}, LB/a;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    new-instance p1, LB/b;

    .line 26
    .line 27
    invoke-direct {p1, v2, v0}, LB/b;-><init>(Lh/M;I)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v1, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 31
    .line 32
    .line 33
    :goto_0
    return-void
.end method

.method public V(Lh1/U;I)LE/t;
    .locals 5

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lq/i;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lq/i;->c(Ljava/lang/Object;)I

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    const/4 v1, 0x0

    .line 10
    if-gez p1, :cond_0

    .line 11
    .line 12
    return-object v1

    .line 13
    :cond_0
    invoke-virtual {v0, p1}, Lq/i;->h(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    check-cast v2, Lh1/c0;

    .line 18
    .line 19
    if-eqz v2, :cond_4

    .line 20
    .line 21
    iget v3, v2, Lh1/c0;->a:I

    .line 22
    .line 23
    and-int v4, v3, p2

    .line 24
    .line 25
    if-eqz v4, :cond_4

    .line 26
    .line 27
    not-int v4, p2

    .line 28
    and-int/2addr v3, v4

    .line 29
    iput v3, v2, Lh1/c0;->a:I

    .line 30
    .line 31
    const/4 v4, 0x4

    .line 32
    if-ne p2, v4, :cond_1

    .line 33
    .line 34
    iget-object p2, v2, Lh1/c0;->b:LE/t;

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    const/16 v4, 0x8

    .line 38
    .line 39
    if-ne p2, v4, :cond_3

    .line 40
    .line 41
    iget-object p2, v2, Lh1/c0;->c:LE/t;

    .line 42
    .line 43
    :goto_0
    and-int/lit8 v3, v3, 0xc

    .line 44
    .line 45
    if-nez v3, :cond_2

    .line 46
    .line 47
    invoke-virtual {v0, p1}, Lq/i;->f(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    const/4 p1, 0x0

    .line 51
    iput p1, v2, Lh1/c0;->a:I

    .line 52
    .line 53
    iput-object v1, v2, Lh1/c0;->b:LE/t;

    .line 54
    .line 55
    iput-object v1, v2, Lh1/c0;->c:LE/t;

    .line 56
    .line 57
    sget-object p1, Lh1/c0;->d:LB/l;

    .line 58
    .line 59
    invoke-virtual {p1, v2}, LB/l;->p(Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    :cond_2
    return-object p2

    .line 63
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 64
    .line 65
    const-string p2, "Must provide flag PRE or POST"

    .line 66
    .line 67
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    throw p1

    .line 71
    :cond_4
    return-object v1
.end method

.method public W(Lh1/U;)V
    .locals 1

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lq/i;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lq/i;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, Lh1/c0;

    .line 10
    .line 11
    if-nez p1, :cond_0

    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    iget v0, p1, Lh1/c0;->a:I

    .line 15
    .line 16
    and-int/lit8 v0, v0, -0x2

    .line 17
    .line 18
    iput v0, p1, Lh1/c0;->a:I

    .line 19
    .line 20
    return-void
.end method

.method public X(Lh1/U;)V
    .locals 6

    .line 1
    iget-object v0, p0, LB/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lq/g;

    .line 4
    .line 5
    invoke-virtual {v0}, Lq/g;->e()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const/4 v2, 0x1

    .line 10
    sub-int/2addr v1, v2

    .line 11
    :goto_0
    if-ltz v1, :cond_1

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Lq/g;->f(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    if-ne p1, v3, :cond_0

    .line 18
    .line 19
    iget-object v3, v0, Lq/g;->i:[Ljava/lang/Object;

    .line 20
    .line 21
    aget-object v4, v3, v1

    .line 22
    .line 23
    sget-object v5, Lq/h;->a:Ljava/lang/Object;

    .line 24
    .line 25
    if-eq v4, v5, :cond_1

    .line 26
    .line 27
    aput-object v5, v3, v1

    .line 28
    .line 29
    iput-boolean v2, v0, Lq/g;->g:Z

    .line 30
    .line 31
    goto :goto_1

    .line 32
    :cond_0
    add-int/lit8 v1, v1, -0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    :goto_1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast v0, Lq/i;

    .line 38
    .line 39
    invoke-virtual {v0, p1}, Lq/i;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    check-cast p1, Lh1/c0;

    .line 44
    .line 45
    if-eqz p1, :cond_2

    .line 46
    .line 47
    const/4 v0, 0x0

    .line 48
    iput v0, p1, Lh1/c0;->a:I

    .line 49
    .line 50
    const/4 v0, 0x0

    .line 51
    iput-object v0, p1, Lh1/c0;->b:LE/t;

    .line 52
    .line 53
    iput-object v0, p1, Lh1/c0;->c:LE/t;

    .line 54
    .line 55
    sget-object v0, Lh1/c0;->d:LB/l;

    .line 56
    .line 57
    invoke-virtual {v0, p1}, LB/l;->p(Ljava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    :cond_2
    return-void
.end method

.method public Y()V
    .locals 9

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lb/j;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, LB/c;->i:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, Ljava/lang/String;

    .line 11
    .line 12
    const-string v2, "key"

    .line 13
    .line 14
    invoke-static {v1, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    iget-object v2, v0, Lb/j;->d:Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    if-nez v2, :cond_0

    .line 24
    .line 25
    iget-object v2, v0, Lb/j;->b:Ljava/util/LinkedHashMap;

    .line 26
    .line 27
    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    check-cast v2, Ljava/lang/Integer;

    .line 32
    .line 33
    if-eqz v2, :cond_0

    .line 34
    .line 35
    iget-object v3, v0, Lb/j;->a:Ljava/util/LinkedHashMap;

    .line 36
    .line 37
    invoke-interface {v3, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    :cond_0
    iget-object v2, v0, Lb/j;->e:Ljava/util/LinkedHashMap;

    .line 41
    .line 42
    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    iget-object v2, v0, Lb/j;->f:Ljava/util/LinkedHashMap;

    .line 46
    .line 47
    invoke-interface {v2, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v3

    .line 51
    const-string v4, ": "

    .line 52
    .line 53
    const-string v5, "Dropping pending result for request "

    .line 54
    .line 55
    const-string v6, "ActivityResultRegistry"

    .line 56
    .line 57
    if-eqz v3, :cond_1

    .line 58
    .line 59
    new-instance v3, Ljava/lang/StringBuilder;

    .line 60
    .line 61
    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    invoke-virtual {v2, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v7

    .line 74
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    invoke-static {v6, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    .line 83
    .line 84
    invoke-interface {v2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    :cond_1
    iget-object v2, v0, Lb/j;->g:Landroid/os/Bundle;

    .line 88
    .line 89
    invoke-virtual {v2, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 90
    .line 91
    .line 92
    move-result v3

    .line 93
    if-eqz v3, :cond_4

    .line 94
    .line 95
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 96
    .line 97
    const/16 v7, 0x22

    .line 98
    .line 99
    const-class v8, Ld/a;

    .line 100
    .line 101
    if-lt v3, v7, :cond_2

    .line 102
    .line 103
    invoke-static {v2, v1, v8}, LA/a;->a(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object v3

    .line 107
    goto :goto_0

    .line 108
    :cond_2
    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 109
    .line 110
    .line 111
    move-result-object v3

    .line 112
    invoke-virtual {v8, v3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    move-result v7

    .line 116
    if-eqz v7, :cond_3

    .line 117
    .line 118
    goto :goto_0

    .line 119
    :cond_3
    const/4 v3, 0x0

    .line 120
    :goto_0
    check-cast v3, Ld/a;

    .line 121
    .line 122
    new-instance v7, Ljava/lang/StringBuilder;

    .line 123
    .line 124
    invoke-direct {v7, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 134
    .line 135
    .line 136
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v3

    .line 140
    invoke-static {v6, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    .line 142
    .line 143
    invoke-virtual {v2, v1}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    :cond_4
    iget-object v0, v0, Lb/j;->c:Ljava/util/LinkedHashMap;

    .line 147
    .line 148
    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    move-result-object v0

    .line 152
    if-nez v0, :cond_5

    .line 153
    .line 154
    return-void

    .line 155
    :cond_5
    new-instance v0, Ljava/lang/ClassCastException;

    .line 156
    .line 157
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 158
    .line 159
    .line 160
    throw v0
.end method

.method public a()V
    .locals 5

    .line 1
    iget-object v0, p0, LB/c;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, LE/o;

    .line 4
    .line 5
    iget-object v1, p0, LB/c;->h:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Landroid/media/MediaCodec;

    .line 8
    .line 9
    const/16 v2, 0x23

    .line 10
    .line 11
    :try_start_0
    sget v3, LY/x;->a:I

    .line 12
    .line 13
    const/16 v4, 0x1e

    .line 14
    .line 15
    if-lt v3, v4, :cond_0

    .line 16
    .line 17
    const/16 v4, 0x21

    .line 18
    .line 19
    if-ge v3, v4, :cond_0

    .line 20
    .line 21
    invoke-virtual {v1}, Landroid/media/MediaCodec;->stop()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :catchall_0
    move-exception v3

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    :goto_0
    if-lt v3, v2, :cond_1

    .line 28
    .line 29
    if-eqz v0, :cond_1

    .line 30
    .line 31
    invoke-virtual {v0, v1}, LE/o;->N(Landroid/media/MediaCodec;)V

    .line 32
    .line 33
    .line 34
    :cond_1
    invoke-virtual {v1}, Landroid/media/MediaCodec;->release()V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :goto_1
    sget v4, LY/x;->a:I

    .line 39
    .line 40
    if-lt v4, v2, :cond_2

    .line 41
    .line 42
    if-eqz v0, :cond_2

    .line 43
    .line 44
    invoke-virtual {v0, v1}, LE/o;->N(Landroid/media/MediaCodec;)V

    .line 45
    .line 46
    .line 47
    :cond_2
    invoke-virtual {v1}, Landroid/media/MediaCodec;->release()V

    .line 48
    .line 49
    .line 50
    throw v3
.end method

.method public b(Landroid/os/Bundle;)V
    .locals 1

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/media/MediaCodec;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->setParameters(Landroid/os/Bundle;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public c(LY/q;)V
    .locals 9

    .line 1
    invoke-virtual {p1}, LY/q;->u()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    invoke-virtual {p1}, LY/q;->u()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    and-int/lit16 v0, v0, 0x80

    .line 13
    .line 14
    if-nez v0, :cond_1

    .line 15
    .line 16
    return-void

    .line 17
    :cond_1
    const/4 v0, 0x6

    .line 18
    invoke-virtual {p1, v0}, LY/q;->H(I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p1}, LY/q;->a()I

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    const/4 v1, 0x4

    .line 26
    div-int/2addr v0, v1

    .line 27
    const/4 v2, 0x0

    .line 28
    const/4 v3, 0x0

    .line 29
    :goto_0
    iget-object v4, p0, LB/c;->i:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast v4, Lb1/D;

    .line 32
    .line 33
    if-ge v3, v0, :cond_4

    .line 34
    .line 35
    iget-object v5, p0, LB/c;->h:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast v5, LT0/f;

    .line 38
    .line 39
    iget-object v6, v5, LT0/f;->b:[B

    .line 40
    .line 41
    invoke-virtual {p1, v6, v2, v1}, LY/q;->f([BII)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v5, v2}, LT0/f;->r(I)V

    .line 45
    .line 46
    .line 47
    const/16 v6, 0x10

    .line 48
    .line 49
    invoke-virtual {v5, v6}, LT0/f;->i(I)I

    .line 50
    .line 51
    .line 52
    move-result v6

    .line 53
    const/4 v7, 0x3

    .line 54
    invoke-virtual {v5, v7}, LT0/f;->u(I)V

    .line 55
    .line 56
    .line 57
    const/16 v7, 0xd

    .line 58
    .line 59
    if-nez v6, :cond_2

    .line 60
    .line 61
    invoke-virtual {v5, v7}, LT0/f;->u(I)V

    .line 62
    .line 63
    .line 64
    goto :goto_1

    .line 65
    :cond_2
    invoke-virtual {v5, v7}, LT0/f;->i(I)I

    .line 66
    .line 67
    .line 68
    move-result v5

    .line 69
    iget-object v6, v4, Lb1/D;->h:Landroid/util/SparseArray;

    .line 70
    .line 71
    invoke-virtual {v6, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v6

    .line 75
    if-nez v6, :cond_3

    .line 76
    .line 77
    iget-object v6, v4, Lb1/D;->h:Landroid/util/SparseArray;

    .line 78
    .line 79
    new-instance v7, Lb1/C;

    .line 80
    .line 81
    new-instance v8, LQ0/j;

    .line 82
    .line 83
    invoke-direct {v8, v4, v5}, LQ0/j;-><init>(Lb1/D;I)V

    .line 84
    .line 85
    .line 86
    invoke-direct {v7, v8}, Lb1/C;-><init>(Lb1/B;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v6, v5, v7}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 90
    .line 91
    .line 92
    iget v5, v4, Lb1/D;->n:I

    .line 93
    .line 94
    add-int/lit8 v5, v5, 0x1

    .line 95
    .line 96
    iput v5, v4, Lb1/D;->n:I

    .line 97
    .line 98
    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    .line 99
    .line 100
    goto :goto_0

    .line 101
    :cond_4
    iget p1, v4, Lb1/D;->a:I

    .line 102
    .line 103
    const/4 v0, 0x2

    .line 104
    if-eq p1, v0, :cond_5

    .line 105
    .line 106
    iget-object p1, v4, Lb1/D;->h:Landroid/util/SparseArray;

    .line 107
    .line 108
    invoke-virtual {p1, v2}, Landroid/util/SparseArray;->remove(I)V

    .line 109
    .line 110
    .line 111
    :cond_5
    return-void
.end method

.method public synthetic d()V
    .locals 0

    .line 1
    return-void
.end method

.method public e(ILc0/b;JI)V
    .locals 7

    .line 1
    iget-object v3, p2, Lc0/b;->i:Landroid/media/MediaCodec$CryptoInfo;

    .line 2
    .line 3
    iget-object p2, p0, LB/c;->h:Ljava/lang/Object;

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Landroid/media/MediaCodec;

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    move v1, p1

    .line 10
    move-wide v4, p3

    .line 11
    move v6, p5

    .line 12
    invoke-virtual/range {v0 .. v6}, Landroid/media/MediaCodec;->queueSecureInputBuffer(IILandroid/media/MediaCodec$CryptoInfo;JI)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public f(IIJI)V
    .locals 8

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Landroid/media/MediaCodec;

    .line 5
    .line 6
    const/4 v3, 0x0

    .line 7
    move v2, p1

    .line 8
    move v4, p2

    .line 9
    move-wide v5, p3

    .line 10
    move v7, p5

    .line 11
    invoke-virtual/range {v1 .. v7}, Landroid/media/MediaCodec;->queueInputBuffer(IIIJI)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public flush()V
    .locals 1

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/media/MediaCodec;

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/media/MediaCodec;->flush()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public g(LY/v;Lv0/p;Lb1/F;)V
    .locals 0

    .line 1
    return-void
.end method

.method public h(Landroid/media/MediaCodec$BufferInfo;)I
    .locals 3

    .line 1
    :cond_0
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/media/MediaCodec;

    .line 4
    .line 5
    const-wide/16 v1, 0x0

    .line 6
    .line 7
    invoke-virtual {v0, p1, v1, v2}, Landroid/media/MediaCodec;->dequeueOutputBuffer(Landroid/media/MediaCodec$BufferInfo;J)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v1, -0x3

    .line 12
    if-eq v0, v1, :cond_0

    .line 13
    .line 14
    return v0
.end method

.method public i()V
    .locals 1

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/media/MediaCodec;

    .line 4
    .line 5
    invoke-static {v0}, Lk0/a;->d(Landroid/media/MediaCodec;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public j(I)Ljava/nio/ByteBuffer;
    .locals 1

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/media/MediaCodec;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->getInputBuffer(I)Ljava/nio/ByteBuffer;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    return-object p1
.end method

.method public k()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, LM/B;

    .line 4
    .line 5
    return-object v0
.end method

.method public l(Landroid/view/Surface;)V
    .locals 1

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/media/MediaCodec;

    .line 4
    .line 5
    invoke-static {v0, p1}, Lf0/s;->n(Landroid/media/MediaCodec;Landroid/view/Surface;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public m(I)V
    .locals 2

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/media/MediaCodec;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-virtual {v0, p1, v1}, Landroid/media/MediaCodec;->releaseOutputBuffer(IZ)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public n()La0/h;
    .locals 3

    .line 1
    new-instance v0, La0/l;

    .line 2
    .line 3
    iget-object v1, p0, LB/c;->i:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, La0/g;

    .line 6
    .line 7
    invoke-interface {v1}, La0/g;->n()La0/h;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    iget-object v2, p0, LB/c;->h:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v2, Landroid/content/Context;

    .line 14
    .line 15
    invoke-direct {v0, v2, v1}, La0/l;-><init>(Landroid/content/Context;La0/h;)V

    .line 16
    .line 17
    .line 18
    return-object v0
.end method

.method public o(Lt0/f;Landroid/os/Handler;)V
    .locals 2

    .line 1
    new-instance v0, Lk0/b;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, p0, p1, v1}, Lk0/b;-><init>(Lk0/l;Lt0/f;I)V

    .line 5
    .line 6
    .line 7
    iget-object p1, p0, LB/c;->h:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p1, Landroid/media/MediaCodec;

    .line 10
    .line 11
    invoke-static {p1, v0, p2}, Lf0/s;->u(Landroid/media/MediaCodec;Lk0/b;Landroid/os/Handler;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public p(I)Ljava/nio/ByteBuffer;
    .locals 1

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/media/MediaCodec;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->getOutputBuffer(I)Ljava/nio/ByteBuffer;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    return-object p1
.end method

.method public q(Lv0/k;J)Lv0/g;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-wide v5, v1, Lv0/k;->j:J

    .line 6
    .line 7
    iget-wide v2, v1, Lv0/k;->i:J

    .line 8
    .line 9
    sub-long/2addr v2, v5

    .line 10
    const-wide/16 v7, 0x4e20

    .line 11
    .line 12
    invoke-static {v7, v8, v2, v3}, Ljava/lang/Math;->min(JJ)J

    .line 13
    .line 14
    .line 15
    move-result-wide v2

    .line 16
    long-to-int v3, v2

    .line 17
    iget-object v2, v0, LB/c;->i:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v2, LY/q;

    .line 20
    .line 21
    invoke-virtual {v2, v3}, LY/q;->D(I)V

    .line 22
    .line 23
    .line 24
    iget-object v4, v2, LY/q;->a:[B

    .line 25
    .line 26
    const/4 v7, 0x0

    .line 27
    invoke-virtual {v1, v4, v7, v3, v7}, Lv0/k;->g([BIIZ)Z

    .line 28
    .line 29
    .line 30
    const/4 v1, -0x1

    .line 31
    const-wide v3, -0x7fffffffffffffffL    # -4.9E-324

    .line 32
    .line 33
    .line 34
    .line 35
    .line 36
    move-wide v10, v3

    .line 37
    const/4 v7, -0x1

    .line 38
    :goto_0
    invoke-virtual {v2}, LY/q;->a()I

    .line 39
    .line 40
    .line 41
    move-result v8

    .line 42
    const/4 v9, 0x4

    .line 43
    if-lt v8, v9, :cond_e

    .line 44
    .line 45
    iget-object v8, v2, LY/q;->a:[B

    .line 46
    .line 47
    iget v12, v2, LY/q;->b:I

    .line 48
    .line 49
    invoke-static {v8, v12}, LA0/c;->a([BI)I

    .line 50
    .line 51
    .line 52
    move-result v8

    .line 53
    const/4 v12, 0x1

    .line 54
    const/16 v13, 0x1ba

    .line 55
    .line 56
    if-eq v8, v13, :cond_0

    .line 57
    .line 58
    invoke-virtual {v2, v12}, LY/q;->H(I)V

    .line 59
    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_0
    invoke-virtual {v2, v9}, LY/q;->H(I)V

    .line 63
    .line 64
    .line 65
    invoke-static {v2}, Lb1/y;->c(LY/q;)J

    .line 66
    .line 67
    .line 68
    move-result-wide v14

    .line 69
    cmp-long v1, v14, v3

    .line 70
    .line 71
    if-eqz v1, :cond_4

    .line 72
    .line 73
    iget-object v1, v0, LB/c;->h:Ljava/lang/Object;

    .line 74
    .line 75
    check-cast v1, LY/v;

    .line 76
    .line 77
    invoke-virtual {v1, v14, v15}, LY/v;->b(J)J

    .line 78
    .line 79
    .line 80
    move-result-wide v14

    .line 81
    cmp-long v1, v14, p2

    .line 82
    .line 83
    if-lez v1, :cond_2

    .line 84
    .line 85
    cmp-long v1, v10, v3

    .line 86
    .line 87
    if-nez v1, :cond_1

    .line 88
    .line 89
    new-instance v7, Lv0/g;

    .line 90
    .line 91
    const/4 v2, -0x1

    .line 92
    move-object v1, v7

    .line 93
    move-wide v3, v14

    .line 94
    invoke-direct/range {v1 .. v6}, Lv0/g;-><init>(IJJ)V

    .line 95
    .line 96
    .line 97
    goto/16 :goto_4

    .line 98
    .line 99
    :cond_1
    int-to-long v1, v7

    .line 100
    add-long v11, v5, v1

    .line 101
    .line 102
    new-instance v1, Lv0/g;

    .line 103
    .line 104
    const/4 v8, 0x0

    .line 105
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
    move-object v7, v1

    .line 111
    invoke-direct/range {v7 .. v12}, Lv0/g;-><init>(IJJ)V

    .line 112
    .line 113
    .line 114
    :goto_1
    move-object v7, v1

    .line 115
    goto/16 :goto_4

    .line 116
    .line 117
    :cond_2
    const-wide/32 v7, 0x186a0

    .line 118
    .line 119
    .line 120
    add-long/2addr v7, v14

    .line 121
    cmp-long v1, v7, p2

    .line 122
    .line 123
    if-lez v1, :cond_3

    .line 124
    .line 125
    iget v1, v2, LY/q;->b:I

    .line 126
    .line 127
    int-to-long v1, v1

    .line 128
    add-long v11, v5, v1

    .line 129
    .line 130
    new-instance v1, Lv0/g;

    .line 131
    .line 132
    const/4 v8, 0x0

    .line 133
    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    .line 134
    .line 135
    .line 136
    .line 137
    .line 138
    move-object v7, v1

    .line 139
    invoke-direct/range {v7 .. v12}, Lv0/g;-><init>(IJJ)V

    .line 140
    .line 141
    .line 142
    goto :goto_1

    .line 143
    :cond_3
    iget v1, v2, LY/q;->b:I

    .line 144
    .line 145
    move v7, v1

    .line 146
    move-wide v10, v14

    .line 147
    :cond_4
    iget v1, v2, LY/q;->c:I

    .line 148
    .line 149
    invoke-virtual {v2}, LY/q;->a()I

    .line 150
    .line 151
    .line 152
    move-result v8

    .line 153
    const/16 v14, 0xa

    .line 154
    .line 155
    if-ge v8, v14, :cond_5

    .line 156
    .line 157
    invoke-virtual {v2, v1}, LY/q;->G(I)V

    .line 158
    .line 159
    .line 160
    goto/16 :goto_3

    .line 161
    .line 162
    :cond_5
    const/16 v8, 0x9

    .line 163
    .line 164
    invoke-virtual {v2, v8}, LY/q;->H(I)V

    .line 165
    .line 166
    .line 167
    invoke-virtual {v2}, LY/q;->u()I

    .line 168
    .line 169
    .line 170
    move-result v8

    .line 171
    and-int/lit8 v8, v8, 0x7

    .line 172
    .line 173
    invoke-virtual {v2}, LY/q;->a()I

    .line 174
    .line 175
    .line 176
    move-result v14

    .line 177
    if-ge v14, v8, :cond_6

    .line 178
    .line 179
    invoke-virtual {v2, v1}, LY/q;->G(I)V

    .line 180
    .line 181
    .line 182
    goto :goto_3

    .line 183
    :cond_6
    invoke-virtual {v2, v8}, LY/q;->H(I)V

    .line 184
    .line 185
    .line 186
    invoke-virtual {v2}, LY/q;->a()I

    .line 187
    .line 188
    .line 189
    move-result v8

    .line 190
    if-ge v8, v9, :cond_7

    .line 191
    .line 192
    invoke-virtual {v2, v1}, LY/q;->G(I)V

    .line 193
    .line 194
    .line 195
    goto :goto_3

    .line 196
    :cond_7
    iget-object v8, v2, LY/q;->a:[B

    .line 197
    .line 198
    iget v14, v2, LY/q;->b:I

    .line 199
    .line 200
    invoke-static {v8, v14}, LA0/c;->a([BI)I

    .line 201
    .line 202
    .line 203
    move-result v8

    .line 204
    const/16 v14, 0x1bb

    .line 205
    .line 206
    if-ne v8, v14, :cond_9

    .line 207
    .line 208
    invoke-virtual {v2, v9}, LY/q;->H(I)V

    .line 209
    .line 210
    .line 211
    invoke-virtual {v2}, LY/q;->A()I

    .line 212
    .line 213
    .line 214
    move-result v8

    .line 215
    invoke-virtual {v2}, LY/q;->a()I

    .line 216
    .line 217
    .line 218
    move-result v14

    .line 219
    if-ge v14, v8, :cond_8

    .line 220
    .line 221
    invoke-virtual {v2, v1}, LY/q;->G(I)V

    .line 222
    .line 223
    .line 224
    goto :goto_3

    .line 225
    :cond_8
    invoke-virtual {v2, v8}, LY/q;->H(I)V

    .line 226
    .line 227
    .line 228
    :cond_9
    :goto_2
    invoke-virtual {v2}, LY/q;->a()I

    .line 229
    .line 230
    .line 231
    move-result v8

    .line 232
    if-lt v8, v9, :cond_d

    .line 233
    .line 234
    iget-object v8, v2, LY/q;->a:[B

    .line 235
    .line 236
    iget v14, v2, LY/q;->b:I

    .line 237
    .line 238
    invoke-static {v8, v14}, LA0/c;->a([BI)I

    .line 239
    .line 240
    .line 241
    move-result v8

    .line 242
    if-eq v8, v13, :cond_d

    .line 243
    .line 244
    const/16 v14, 0x1b9

    .line 245
    .line 246
    if-ne v8, v14, :cond_a

    .line 247
    .line 248
    goto :goto_3

    .line 249
    :cond_a
    ushr-int/lit8 v8, v8, 0x8

    .line 250
    .line 251
    if-eq v8, v12, :cond_b

    .line 252
    .line 253
    goto :goto_3

    .line 254
    :cond_b
    invoke-virtual {v2, v9}, LY/q;->H(I)V

    .line 255
    .line 256
    .line 257
    invoke-virtual {v2}, LY/q;->a()I

    .line 258
    .line 259
    .line 260
    move-result v8

    .line 261
    const/4 v14, 0x2

    .line 262
    if-ge v8, v14, :cond_c

    .line 263
    .line 264
    invoke-virtual {v2, v1}, LY/q;->G(I)V

    .line 265
    .line 266
    .line 267
    goto :goto_3

    .line 268
    :cond_c
    invoke-virtual {v2}, LY/q;->A()I

    .line 269
    .line 270
    .line 271
    move-result v8

    .line 272
    iget v14, v2, LY/q;->c:I

    .line 273
    .line 274
    iget v15, v2, LY/q;->b:I

    .line 275
    .line 276
    add-int/2addr v15, v8

    .line 277
    invoke-static {v14, v15}, Ljava/lang/Math;->min(II)I

    .line 278
    .line 279
    .line 280
    move-result v8

    .line 281
    invoke-virtual {v2, v8}, LY/q;->G(I)V

    .line 282
    .line 283
    .line 284
    goto :goto_2

    .line 285
    :cond_d
    :goto_3
    iget v1, v2, LY/q;->b:I

    .line 286
    .line 287
    goto/16 :goto_0

    .line 288
    .line 289
    :cond_e
    cmp-long v2, v10, v3

    .line 290
    .line 291
    if-eqz v2, :cond_f

    .line 292
    .line 293
    int-to-long v1, v1

    .line 294
    add-long v12, v5, v1

    .line 295
    .line 296
    new-instance v7, Lv0/g;

    .line 297
    .line 298
    const/4 v9, -0x2

    .line 299
    move-object v8, v7

    .line 300
    invoke-direct/range {v8 .. v13}, Lv0/g;-><init>(IJJ)V

    .line 301
    .line 302
    .line 303
    goto :goto_4

    .line 304
    :cond_f
    sget-object v7, Lv0/g;->d:Lv0/g;

    .line 305
    .line 306
    :goto_4
    return-object v7
.end method

.method public r(IJ)V
    .locals 1

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/media/MediaCodec;

    .line 4
    .line 5
    invoke-virtual {v0, p1, p2, p3}, Landroid/media/MediaCodec;->releaseOutputBuffer(IJ)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public s()I
    .locals 3

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/media/MediaCodec;

    .line 4
    .line 5
    const-wide/16 v1, 0x0

    .line 6
    .line 7
    invoke-virtual {v0, v1, v2}, Landroid/media/MediaCodec;->dequeueInputBuffer(J)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    return v0
.end method

.method public t(I)V
    .locals 1

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/media/MediaCodec;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Landroid/media/MediaCodec;->setVideoScalingMode(I)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public u()V
    .locals 3

    .line 1
    sget-object v0, LY/x;->f:[B

    .line 2
    .line 3
    iget-object v1, p0, LB/c;->i:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, LY/q;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    array-length v2, v0

    .line 11
    invoke-virtual {v1, v0, v2}, LY/q;->E([BI)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public v(Landroid/net/Uri;La0/j;)Li0/n;
    .locals 1

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lr0/o;

    .line 4
    .line 5
    invoke-interface {v0, p1, p2}, Lr0/o;->v(Landroid/net/Uri;La0/j;)Li0/n;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    iget-object p2, p0, LB/c;->i:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p2, Ljava/util/List;

    .line 12
    .line 13
    if-eqz p2, :cond_1

    .line 14
    .line 15
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    invoke-virtual {p1, p2}, Li0/n;->a(Ljava/util/List;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    check-cast p1, Li0/n;

    .line 27
    .line 28
    :cond_1
    :goto_0
    return-object p1
.end method

.method public w()Lr0/o;
    .locals 4

    .line 1
    new-instance v0, LB/c;

    .line 2
    .line 3
    iget-object v1, p0, LB/c;->h:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Lf1/d;

    .line 6
    .line 7
    invoke-virtual {v1}, Lf1/d;->w()Lr0/o;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    iget-object v2, p0, LB/c;->i:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v2, Ljava/util/List;

    .line 14
    .line 15
    const/16 v3, 0x19

    .line 16
    .line 17
    invoke-direct {v0, v1, v3, v2}, LB/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    return-object v0
.end method

.method public synthetic x([BII)LS0/d;
    .locals 0

    .line 1
    invoke-static {p0, p1, p3}, LE/h;->b(LS0/j;[BI)LS0/b;

    move-result-object p1

    return-object p1
.end method

.method public y(Ljava/lang/CharSequence;IILM/y;)Z
    .locals 3

    .line 1
    iget v0, p4, LM/y;->c:I

    .line 2
    .line 3
    and-int/lit8 v0, v0, 0x4

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    if-lez v0, :cond_0

    .line 7
    .line 8
    return v1

    .line 9
    :cond_0
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, LM/B;

    .line 12
    .line 13
    if-nez v0, :cond_2

    .line 14
    .line 15
    new-instance v0, LM/B;

    .line 16
    .line 17
    instance-of v2, p1, Landroid/text/Spannable;

    .line 18
    .line 19
    if-eqz v2, :cond_1

    .line 20
    .line 21
    check-cast p1, Landroid/text/Spannable;

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_1
    new-instance v2, Landroid/text/SpannableString;

    .line 25
    .line 26
    invoke-direct {v2, p1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 27
    .line 28
    .line 29
    move-object p1, v2

    .line 30
    :goto_0
    invoke-direct {v0, p1}, LM/B;-><init>(Landroid/text/Spannable;)V

    .line 31
    .line 32
    .line 33
    iput-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 34
    .line 35
    :cond_2
    iget-object p1, p0, LB/c;->i:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast p1, LB2/a;

    .line 38
    .line 39
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    .line 41
    .line 42
    new-instance p1, LM/z;

    .line 43
    .line 44
    invoke-direct {p1, p4}, LM/z;-><init>(LM/y;)V

    .line 45
    .line 46
    .line 47
    iget-object p4, p0, LB/c;->h:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast p4, LM/B;

    .line 50
    .line 51
    const/16 v0, 0x21

    .line 52
    .line 53
    invoke-virtual {p4, p1, p2, p3, v0}, LM/B;->setSpan(Ljava/lang/Object;III)V

    .line 54
    .line 55
    .line 56
    return v1
.end method

.method public z()Landroid/media/MediaFormat;
    .locals 1

    .line 1
    iget-object v0, p0, LB/c;->h:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/media/MediaCodec;

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/media/MediaCodec;->getOutputFormat()Landroid/media/MediaFormat;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    return-object v0
.end method
