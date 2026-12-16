.class public final LB/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements LS0/d;


# instance fields
.field public final synthetic g:I

.field public h:Ljava/lang/Object;

.field public i:Ljava/lang/Object;

.field public j:Ljava/lang/Object;

.field public k:Ljava/lang/Object;

.field public l:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x4

    iput v0, p0, LB/g;->g:I

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, LB/g;->l:Ljava/lang/Object;

    .line 38
    const-string v0, "GET"

    iput-object v0, p0, LB/g;->h:Ljava/lang/Object;

    .line 39
    new-instance v0, Lp0/c;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lp0/c;-><init>(I)V

    iput-object v0, p0, LB/g;->j:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(LY0/c;Ljava/util/HashMap;Ljava/util/HashMap;Ljava/util/HashMap;)V
    .locals 2

    const/4 v0, 0x2

    iput v0, p0, LB/g;->g:I

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, LB/g;->h:Ljava/lang/Object;

    .line 11
    iput-object p3, p0, LB/g;->k:Ljava/lang/Object;

    .line 12
    iput-object p4, p0, LB/g;->l:Ljava/lang/Object;

    .line 13
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p2

    iput-object p2, p0, LB/g;->j:Ljava/lang/Object;

    .line 14
    new-instance p2, Ljava/util/TreeSet;

    invoke-direct {p2}, Ljava/util/TreeSet;-><init>()V

    const/4 p3, 0x0

    .line 15
    invoke-virtual {p1, p2, p3}, LY0/c;->d(Ljava/util/TreeSet;Z)V

    .line 16
    invoke-virtual {p2}, Ljava/util/TreeSet;->size()I

    move-result p1

    new-array p1, p1, [J

    .line 17
    invoke-virtual {p2}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p4

    if-eqz p4, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/Long;

    invoke-virtual {p4}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    add-int/lit8 p4, p3, 0x1

    .line 18
    aput-wide v0, p1, p3

    move p3, p4

    goto :goto_0

    .line 19
    :cond_0
    iput-object p1, p0, LB/g;->i:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x1

    iput v0, p0, LB/g;->g:I

    const/4 v1, 0x0

    const-string v2, "server"

    invoke-static {p1, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "user"

    invoke-static {p2, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "pass"

    invoke-static {p3, v2}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, LB/g;->h:Ljava/lang/Object;

    iput-object p3, p0, LB/g;->i:Ljava/lang/Object;

    .line 3
    invoke-static {p1}, Landroid/support/v4/media/session/b;->G(Ljava/lang/String;)Lq2/n;

    move-result-object p1

    if-eqz p1, :cond_0

    iput-object p1, p0, LB/g;->k:Ljava/lang/Object;

    .line 4
    new-array p2, v0, [C

    const/16 p3, 0x2f

    aput-char p3, p2, v1

    iget-object p1, p1, Lq2/n;->h:Ljava/lang/String;

    invoke-static {p1, p2}, Lh2/g;->Y0(Ljava/lang/String;[C)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, LB/g;->j:Ljava/lang/Object;

    .line 5
    new-instance p1, Lh2/e;

    const-string p2, "^[A-Za-z0-9+/=\\s]+$"

    invoke-direct {p1, p2}, Lh2/e;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, LB/g;->l:Ljava/lang/Object;

    return-void

    .line 6
    :cond_0
    new-instance p1, LD1/S;

    .line 7
    const-string p2, "La direcci\u00f3n del servidor no es v\u00e1lida"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 8
    throw p1
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, LB/g;->g:I

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 21
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    iput-object p1, p0, LB/g;->h:Ljava/lang/Object;

    .line 23
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    iput-object p2, p0, LB/g;->i:Ljava/lang/Object;

    .line 25
    iput-object p3, p0, LB/g;->j:Ljava/lang/Object;

    .line 26
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    iput-object p4, p0, LB/g;->l:Ljava/lang/Object;

    .line 28
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "-"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 29
    iput-object p1, p0, LB/g;->k:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ln1/b;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, LB/g;->g:I

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    iget-object v0, p1, Ln1/b;->a:Ljava/util/List;

    invoke-static {v0}, LN1/i;->L0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, LB/g;->h:Ljava/lang/Object;

    .line 32
    iget-object v0, p1, Ln1/b;->b:Ljava/util/List;

    invoke-static {v0}, LN1/i;->L0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, LB/g;->i:Ljava/lang/Object;

    .line 33
    iget-object v0, p1, Ln1/b;->c:Ljava/util/List;

    invoke-static {v0}, LN1/i;->L0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, LB/g;->j:Ljava/lang/Object;

    .line 34
    iget-object v0, p1, Ln1/b;->d:Ljava/util/List;

    invoke-static {v0}, LN1/i;->L0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, LB/g;->k:Ljava/lang/Object;

    .line 35
    iget-object p1, p1, Ln1/b;->e:Ljava/util/List;

    invoke-static {p1}, LN1/i;->L0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, LB/g;->l:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Z)V
    .locals 0

    .line 1
    const/4 p1, 0x4

    iput p1, p0, LB/g;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_5

    .line 7
    .line 8
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    goto :goto_1

    .line 15
    :cond_0
    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    instance-of p1, p0, Lorg/json/JSONArray;

    .line 20
    .line 21
    if-nez p1, :cond_5

    .line 22
    .line 23
    instance-of p1, p0, Lorg/json/JSONObject;

    .line 24
    .line 25
    if-eqz p1, :cond_1

    .line 26
    .line 27
    goto :goto_1

    .line 28
    :cond_1
    if-eqz p0, :cond_2

    .line 29
    .line 30
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    if-eqz p0, :cond_2

    .line 35
    .line 36
    invoke-static {p0}, Lh2/g;->X0(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    goto :goto_0

    .line 45
    :cond_2
    move-object p0, v1

    .line 46
    :goto_0
    if-eqz p0, :cond_5

    .line 47
    .line 48
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    if-nez p1, :cond_3

    .line 53
    .line 54
    goto :goto_1

    .line 55
    :cond_3
    const-string p1, "null"

    .line 56
    .line 57
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    if-eqz p1, :cond_4

    .line 62
    .line 63
    goto :goto_1

    .line 64
    :cond_4
    move-object v1, p0

    .line 65
    :cond_5
    :goto_1
    return-object v1
.end method

.method public static d(Lorg/json/JSONObject;ILjava/util/ArrayList;)V
    .locals 10

    .line 1
    const-string v0, "id"

    .line 2
    .line 3
    invoke-static {p0, v0}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v2

    .line 7
    if-nez v2, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    const-string v0, "info"

    .line 11
    .line 12
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    const-string v1, "season"

    .line 17
    .line 18
    invoke-static {p0, v1}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    invoke-static {v1}, Lh2/m;->s0(Ljava/lang/String;)Ljava/lang/Double;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    if-eqz v1, :cond_1

    .line 29
    .line 30
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    .line 31
    .line 32
    .line 33
    move-result-wide v3

    .line 34
    double-to-int p1, v3

    .line 35
    :goto_0
    move v3, p1

    .line 36
    goto :goto_1

    .line 37
    :cond_1
    if-lez p1, :cond_2

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    const/4 p1, 0x1

    .line 41
    const/4 v3, 0x1

    .line 42
    :goto_1
    const-string p1, "episode_num"

    .line 43
    .line 44
    const/4 v1, 0x0

    .line 45
    invoke-static {p0, p1, v1}, LB/g;->r(Lorg/json/JSONObject;Ljava/lang/String;I)I

    .line 46
    .line 47
    .line 48
    move-result v4

    .line 49
    const-string p1, "title"

    .line 50
    .line 51
    invoke-static {p0, p1}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    if-nez p1, :cond_3

    .line 56
    .line 57
    const-string p1, "Episodio "

    .line 58
    .line 59
    invoke-static {v4, p1}, LE/h;->k(ILjava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    :cond_3
    move-object v5, p1

    .line 64
    const-string p1, "container_extension"

    .line 65
    .line 66
    invoke-static {p0, p1}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    if-nez p0, :cond_4

    .line 71
    .line 72
    const-string p0, "mp4"

    .line 73
    .line 74
    :cond_4
    move-object v6, p0

    .line 75
    const/4 p0, 0x0

    .line 76
    if-eqz v0, :cond_5

    .line 77
    .line 78
    const-string p1, "plot"

    .line 79
    .line 80
    invoke-static {v0, p1}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    move-object v7, p1

    .line 85
    goto :goto_2

    .line 86
    :cond_5
    move-object v7, p0

    .line 87
    :goto_2
    if-eqz v0, :cond_6

    .line 88
    .line 89
    const-string p1, "movie_image"

    .line 90
    .line 91
    invoke-static {v0, p1}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    move-object v8, p1

    .line 96
    goto :goto_3

    .line 97
    :cond_6
    move-object v8, p0

    .line 98
    :goto_3
    if-eqz v0, :cond_8

    .line 99
    .line 100
    const-string p1, "duration_secs"

    .line 101
    .line 102
    invoke-static {v0, p1, v1}, LB/g;->r(Lorg/json/JSONObject;Ljava/lang/String;I)I

    .line 103
    .line 104
    .line 105
    move-result p1

    .line 106
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 107
    .line 108
    .line 109
    move-result-object v1

    .line 110
    if-lez p1, :cond_7

    .line 111
    .line 112
    goto :goto_4

    .line 113
    :cond_7
    move-object v1, p0

    .line 114
    :goto_4
    if-eqz v1, :cond_8

    .line 115
    .line 116
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 117
    .line 118
    .line 119
    move-result p0

    .line 120
    :goto_5
    move v9, p0

    .line 121
    goto :goto_6

    .line 122
    :cond_8
    if-eqz v0, :cond_9

    .line 123
    .line 124
    const-string p0, "duration"

    .line 125
    .line 126
    invoke-static {v0, p0}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object p0

    .line 130
    :cond_9
    invoke-static {p0}, LB/g;->x(Ljava/lang/String;)I

    .line 131
    .line 132
    .line 133
    move-result p0

    .line 134
    goto :goto_5

    .line 135
    :goto_6
    new-instance p0, LD1/m;

    .line 136
    .line 137
    move-object v1, p0

    .line 138
    invoke-direct/range {v1 .. v9}, LD1/m;-><init>(Ljava/lang/String;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    .line 139
    .line 140
    .line 141
    invoke-virtual {p2, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 142
    .line 143
    .line 144
    return-void
.end method

.method public static m(Lorg/json/JSONObject;)D
    .locals 2

    .line 1
    const-string v0, "rating"

    .line 2
    .line 3
    invoke-static {p0, v0}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const/16 v0, 0x2c

    .line 10
    .line 11
    const/16 v1, 0x2e

    .line 12
    .line 13
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    const-string v0, "replace(...)"

    .line 18
    .line 19
    invoke-static {p0, v0}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-static {p0}, Lh2/m;->s0(Ljava/lang/String;)Ljava/lang/Double;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    if-eqz p0, :cond_0

    .line 27
    .line 28
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    .line 29
    .line 30
    .line 31
    move-result-wide v0

    .line 32
    goto :goto_0

    .line 33
    :cond_0
    const-wide/16 v0, 0x0

    .line 34
    .line 35
    :goto_0
    return-wide v0
.end method

.method public static n(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1
    const-string v0, "UTF-8"

    .line 2
    .line 3
    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    const-string v0, "encode(...)"

    .line 8
    .line 9
    invoke-static {p0, v0}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    const-string v0, "+"

    .line 13
    .line 14
    const-string v1, "%20"

    .line 15
    .line 16
    invoke-static {p0, v0, v1}, Lh2/o;->y0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0
.end method

.method public static o(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 6

    .line 1
    const-string v0, "backdrop_path"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    instance-of v0, p0, Lorg/json/JSONArray;

    .line 8
    .line 9
    const-string v1, "http"

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    const/4 v3, 0x0

    .line 13
    if-eqz v0, :cond_3

    .line 14
    .line 15
    check-cast p0, Lorg/json/JSONArray;

    .line 16
    .line 17
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    invoke-static {v2, v0}, Ly2/d;->O(II)Le2/c;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    new-instance v4, Ljava/util/ArrayList;

    .line 26
    .line 27
    const/16 v5, 0xa

    .line 28
    .line 29
    invoke-static {v0, v5}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 30
    .line 31
    .line 32
    move-result v5

    .line 33
    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0}, Le2/a;->iterator()Ljava/util/Iterator;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    :goto_0
    move-object v5, v0

    .line 41
    check-cast v5, Le2/b;

    .line 42
    .line 43
    iget-boolean v5, v5, Le2/b;->i:Z

    .line 44
    .line 45
    if-eqz v5, :cond_0

    .line 46
    .line 47
    move-object v5, v0

    .line 48
    check-cast v5, Le2/b;

    .line 49
    .line 50
    invoke-virtual {v5}, Le2/b;->a()I

    .line 51
    .line 52
    .line 53
    move-result v5

    .line 54
    invoke-virtual {p0, v5}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v5

    .line 58
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_0
    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    if-eqz v0, :cond_2

    .line 71
    .line 72
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    move-object v4, v0

    .line 77
    check-cast v4, Ljava/lang/String;

    .line 78
    .line 79
    invoke-static {v4}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 80
    .line 81
    .line 82
    invoke-static {v4, v1, v2}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 83
    .line 84
    .line 85
    move-result v4

    .line 86
    if-eqz v4, :cond_1

    .line 87
    .line 88
    move-object v3, v0

    .line 89
    :cond_2
    check-cast v3, Ljava/lang/String;

    .line 90
    .line 91
    goto :goto_2

    .line 92
    :cond_3
    instance-of v0, p0, Ljava/lang/String;

    .line 93
    .line 94
    if-eqz v0, :cond_5

    .line 95
    .line 96
    move-object v0, p0

    .line 97
    check-cast v0, Ljava/lang/String;

    .line 98
    .line 99
    invoke-static {v0, v1, v2}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 100
    .line 101
    .line 102
    move-result v0

    .line 103
    if-eqz v0, :cond_4

    .line 104
    .line 105
    goto :goto_1

    .line 106
    :cond_4
    move-object p0, v3

    .line 107
    :goto_1
    move-object v3, p0

    .line 108
    check-cast v3, Ljava/lang/String;

    .line 109
    .line 110
    :cond_5
    :goto_2
    return-object v3
.end method

.method public static r(Lorg/json/JSONObject;Ljava/lang/String;I)I
    .locals 0

    .line 1
    invoke-static {p0, p1}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    invoke-static {p0}, Lh2/m;->s0(Ljava/lang/String;)Ljava/lang/Double;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    .line 14
    .line 15
    .line 16
    move-result-wide p0

    .line 17
    double-to-int p2, p0

    .line 18
    :cond_0
    return p2
.end method

.method public static u(Lorg/json/JSONObject;Ljava/lang/String;)J
    .locals 0

    .line 1
    invoke-static {p0, p1}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    invoke-static {p0}, Lh2/m;->s0(Ljava/lang/String;)Ljava/lang/Double;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    invoke-virtual {p0}, Ljava/lang/Double;->doubleValue()D

    .line 14
    .line 15
    .line 16
    move-result-wide p0

    .line 17
    double-to-long p0, p0

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    const-wide/16 p0, 0x0

    .line 20
    .line 21
    :goto_0
    return-wide p0
.end method

.method public static w(Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 3

    .line 1
    invoke-static {p0}, Lh2/g;->X0(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const-string v0, "["

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-static {p0, v0, v1}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-eqz v0, :cond_0

    .line 17
    .line 18
    new-instance v0, Lorg/json/JSONArray;

    .line 19
    .line 20
    invoke-direct {v0, p0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_0
    const-string v0, "{"

    .line 25
    .line 26
    invoke-static {p0, v0, v1}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-eqz v0, :cond_3

    .line 31
    .line 32
    new-instance v0, Lorg/json/JSONObject;

    .line 33
    .line 34
    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    new-instance p0, Lorg/json/JSONArray;

    .line 38
    .line 39
    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    const-string v2, "keys(...)"

    .line 47
    .line 48
    invoke-static {v1, v2}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 52
    .line 53
    .line 54
    move-result v2

    .line 55
    if-eqz v2, :cond_2

    .line 56
    .line 57
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v2

    .line 61
    check-cast v2, Ljava/lang/String;

    .line 62
    .line 63
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    if-eqz v2, :cond_1

    .line 68
    .line 69
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 70
    .line 71
    .line 72
    goto :goto_0

    .line 73
    :cond_2
    move-object v0, p0

    .line 74
    goto :goto_1

    .line 75
    :cond_3
    new-instance v0, Lorg/json/JSONArray;

    .line 76
    .line 77
    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 78
    .line 79
    .line 80
    :goto_1
    return-object v0
.end method

.method public static x(Ljava/lang/String;)I
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p0, :cond_7

    .line 3
    .line 4
    invoke-static {p0}, Lh2/g;->J0(Ljava/lang/CharSequence;)Z

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    if-eqz v1, :cond_0

    .line 9
    .line 10
    goto/16 :goto_2

    .line 11
    .line 12
    :cond_0
    const-string v1, ":"

    .line 13
    .line 14
    filled-new-array {v1}, [Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    aget-object v2, v1, v0

    .line 19
    .line 20
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    if-nez v3, :cond_1

    .line 25
    .line 26
    invoke-static {p0, v1, v0, v0}, Lh2/g;->M0(Ljava/lang/String;[Ljava/lang/String;ZI)Lh2/c;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    new-instance v2, Lg2/m;

    .line 31
    .line 32
    invoke-direct {v2, v1}, Lg2/m;-><init>(Lh2/c;)V

    .line 33
    .line 34
    .line 35
    new-instance v1, Ljava/util/ArrayList;

    .line 36
    .line 37
    const/16 v3, 0xa

    .line 38
    .line 39
    invoke-static {v2, v3}, LN1/k;->u0(Ljava/lang/Iterable;I)I

    .line 40
    .line 41
    .line 42
    move-result v3

    .line 43
    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v2}, Lg2/m;->iterator()Ljava/util/Iterator;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    :goto_0
    move-object v3, v2

    .line 51
    check-cast v3, Lh2/b;

    .line 52
    .line 53
    invoke-virtual {v3}, Lh2/b;->hasNext()Z

    .line 54
    .line 55
    .line 56
    move-result v4

    .line 57
    if-eqz v4, :cond_2

    .line 58
    .line 59
    invoke-virtual {v3}, Lh2/b;->next()Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v3

    .line 63
    check-cast v3, Le2/c;

    .line 64
    .line 65
    invoke-static {p0, v3}, Lh2/g;->S0(Ljava/lang/String;Le2/c;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    goto :goto_0

    .line 73
    :cond_1
    invoke-static {v0, p0, v2, v0}, Lh2/g;->Q0(ILjava/lang/String;Ljava/lang/String;Z)Ljava/util/List;

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    :cond_2
    new-instance p0, Ljava/util/ArrayList;

    .line 78
    .line 79
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 80
    .line 81
    .line 82
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 83
    .line 84
    .line 85
    move-result-object v1

    .line 86
    :cond_3
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 87
    .line 88
    .line 89
    move-result v2

    .line 90
    if-eqz v2, :cond_4

    .line 91
    .line 92
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v2

    .line 96
    check-cast v2, Ljava/lang/String;

    .line 97
    .line 98
    invoke-static {v2}, Lh2/g;->X0(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 99
    .line 100
    .line 101
    move-result-object v2

    .line 102
    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v2

    .line 106
    invoke-static {v2}, Lh2/n;->t0(Ljava/lang/String;)Ljava/lang/Integer;

    .line 107
    .line 108
    .line 109
    move-result-object v2

    .line 110
    if-eqz v2, :cond_3

    .line 111
    .line 112
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    goto :goto_1

    .line 116
    :cond_4
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 117
    .line 118
    .line 119
    move-result v1

    .line 120
    const/4 v2, 0x1

    .line 121
    const/4 v3, 0x2

    .line 122
    if-eq v1, v3, :cond_6

    .line 123
    .line 124
    const/4 v4, 0x3

    .line 125
    if-eq v1, v4, :cond_5

    .line 126
    .line 127
    goto :goto_2

    .line 128
    :cond_5
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object v0

    .line 132
    check-cast v0, Ljava/lang/Number;

    .line 133
    .line 134
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 135
    .line 136
    .line 137
    move-result v0

    .line 138
    mul-int/lit16 v0, v0, 0xe10

    .line 139
    .line 140
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object v1

    .line 144
    check-cast v1, Ljava/lang/Number;

    .line 145
    .line 146
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    .line 147
    .line 148
    .line 149
    move-result v1

    .line 150
    mul-int/lit8 v1, v1, 0x3c

    .line 151
    .line 152
    add-int/2addr v1, v0

    .line 153
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 154
    .line 155
    .line 156
    move-result-object p0

    .line 157
    check-cast p0, Ljava/lang/Number;

    .line 158
    .line 159
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    .line 160
    .line 161
    .line 162
    move-result p0

    .line 163
    add-int v0, p0, v1

    .line 164
    .line 165
    goto :goto_2

    .line 166
    :cond_6
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    move-result-object v0

    .line 170
    check-cast v0, Ljava/lang/Number;

    .line 171
    .line 172
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 173
    .line 174
    .line 175
    move-result v0

    .line 176
    mul-int/lit8 v0, v0, 0x3c

    .line 177
    .line 178
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 179
    .line 180
    .line 181
    move-result-object p0

    .line 182
    check-cast p0, Ljava/lang/Number;

    .line 183
    .line 184
    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    .line 185
    .line 186
    .line 187
    move-result p0

    .line 188
    add-int/2addr v0, p0

    .line 189
    :cond_7
    :goto_2
    return v0
.end method


# virtual methods
.method public A(IILS1/c;)Ljava/lang/Object;
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p3

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x2

    .line 7
    const/4 v4, 0x1

    .line 8
    instance-of v5, v1, LD1/O;

    .line 9
    .line 10
    if-eqz v5, :cond_0

    .line 11
    .line 12
    move-object v5, v1

    .line 13
    check-cast v5, LD1/O;

    .line 14
    .line 15
    iget v6, v5, LD1/O;->m:I

    .line 16
    .line 17
    const/high16 v7, -0x80000000

    .line 18
    .line 19
    and-int v8, v6, v7

    .line 20
    .line 21
    if-eqz v8, :cond_0

    .line 22
    .line 23
    sub-int/2addr v6, v7

    .line 24
    iput v6, v5, LD1/O;->m:I

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    new-instance v5, LD1/O;

    .line 28
    .line 29
    invoke-direct {v5, v0, v1}, LD1/O;-><init>(LB/g;LS1/c;)V

    .line 30
    .line 31
    .line 32
    :goto_0
    iget-object v1, v5, LD1/O;->k:Ljava/lang/Object;

    .line 33
    .line 34
    sget-object v6, LR1/a;->g:LR1/a;

    .line 35
    .line 36
    iget v7, v5, LD1/O;->m:I

    .line 37
    .line 38
    if-eqz v7, :cond_2

    .line 39
    .line 40
    if-ne v7, v4, :cond_1

    .line 41
    .line 42
    iget-object v5, v5, LD1/O;->j:LB/g;

    .line 43
    .line 44
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    goto :goto_1

    .line 48
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 49
    .line 50
    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 51
    .line 52
    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    throw v1

    .line 56
    :cond_2
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    new-instance v7, LM1/e;

    .line 64
    .line 65
    const-string v8, "stream_id"

    .line 66
    .line 67
    invoke-direct {v7, v8, v1}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 68
    .line 69
    .line 70
    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    new-instance v8, LM1/e;

    .line 75
    .line 76
    const-string v9, "limit"

    .line 77
    .line 78
    invoke-direct {v8, v9, v1}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 79
    .line 80
    .line 81
    new-array v1, v3, [LM1/e;

    .line 82
    .line 83
    aput-object v7, v1, v2

    .line 84
    .line 85
    aput-object v8, v1, v4

    .line 86
    .line 87
    iput-object v0, v5, LD1/O;->j:LB/g;

    .line 88
    .line 89
    iput v4, v5, LD1/O;->m:I

    .line 90
    .line 91
    const-string v7, "get_short_epg"

    .line 92
    .line 93
    invoke-virtual {v0, v7, v1, v5}, LB/g;->i(Ljava/lang/String;[LM1/e;LS1/c;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    if-ne v1, v6, :cond_3

    .line 98
    .line 99
    return-object v6

    .line 100
    :cond_3
    move-object v5, v0

    .line 101
    :goto_1
    check-cast v1, Ljava/lang/String;

    .line 102
    .line 103
    invoke-static {v1}, Lh2/g;->X0(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 104
    .line 105
    .line 106
    move-result-object v1

    .line 107
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v1

    .line 111
    const-string v6, "{"

    .line 112
    .line 113
    invoke-static {v1, v6, v2}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 114
    .line 115
    .line 116
    move-result v6

    .line 117
    sget-object v7, LN1/r;->g:LN1/r;

    .line 118
    .line 119
    if-nez v6, :cond_4

    .line 120
    .line 121
    return-object v7

    .line 122
    :cond_4
    new-instance v6, Lorg/json/JSONObject;

    .line 123
    .line 124
    invoke-direct {v6, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 125
    .line 126
    .line 127
    const-string v1, "epg_listings"

    .line 128
    .line 129
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 130
    .line 131
    .line 132
    move-result-object v1

    .line 133
    if-nez v1, :cond_5

    .line 134
    .line 135
    return-object v7

    .line 136
    :cond_5
    new-instance v6, Ljava/util/ArrayList;

    .line 137
    .line 138
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    .line 139
    .line 140
    .line 141
    move-result v7

    .line 142
    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 143
    .line 144
    .line 145
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    .line 146
    .line 147
    .line 148
    move-result v7

    .line 149
    :goto_2
    if-ge v2, v7, :cond_a

    .line 150
    .line 151
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 152
    .line 153
    .line 154
    move-result-object v8

    .line 155
    if-nez v8, :cond_7

    .line 156
    .line 157
    :cond_6
    :goto_3
    const/4 v3, 0x1

    .line 158
    goto :goto_6

    .line 159
    :cond_7
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 160
    .line 161
    .line 162
    const-string v9, "start_timestamp"

    .line 163
    .line 164
    invoke-static {v8, v9}, LB/g;->u(Lorg/json/JSONObject;Ljava/lang/String;)J

    .line 165
    .line 166
    .line 167
    move-result-wide v9

    .line 168
    const-string v11, "stop_timestamp"

    .line 169
    .line 170
    invoke-static {v8, v11}, LB/g;->u(Lorg/json/JSONObject;Ljava/lang/String;)J

    .line 171
    .line 172
    .line 173
    move-result-wide v11

    .line 174
    const-wide/16 v13, 0x0

    .line 175
    .line 176
    cmp-long v15, v9, v13

    .line 177
    .line 178
    if-lez v15, :cond_9

    .line 179
    .line 180
    cmp-long v13, v11, v9

    .line 181
    .line 182
    if-gtz v13, :cond_8

    .line 183
    .line 184
    goto :goto_4

    .line 185
    :cond_8
    new-instance v13, LD1/l;

    .line 186
    .line 187
    const-string v14, "title"

    .line 188
    .line 189
    invoke-static {v8, v14}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 190
    .line 191
    .line 192
    move-result-object v14

    .line 193
    invoke-virtual {v5, v14}, LB/g;->k(Ljava/lang/String;)Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object v15

    .line 197
    const-string v14, "description"

    .line 198
    .line 199
    invoke-static {v8, v14}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object v8

    .line 203
    invoke-virtual {v5, v8}, LB/g;->k(Ljava/lang/String;)Ljava/lang/String;

    .line 204
    .line 205
    .line 206
    move-result-object v16

    .line 207
    const/16 v8, 0x3e8

    .line 208
    .line 209
    int-to-long v3, v8

    .line 210
    mul-long v17, v9, v3

    .line 211
    .line 212
    mul-long v19, v11, v3

    .line 213
    .line 214
    move-object v14, v13

    .line 215
    invoke-direct/range {v14 .. v20}, LD1/l;-><init>(Ljava/lang/String;Ljava/lang/String;JJ)V

    .line 216
    .line 217
    .line 218
    goto :goto_5

    .line 219
    :cond_9
    :goto_4
    const/4 v13, 0x0

    .line 220
    :goto_5
    if-eqz v13, :cond_6

    .line 221
    .line 222
    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 223
    .line 224
    .line 225
    goto :goto_3

    .line 226
    :goto_6
    add-int/2addr v2, v3

    .line 227
    const/4 v3, 0x2

    .line 228
    const/4 v4, 0x1

    .line 229
    goto :goto_2

    .line 230
    :cond_a
    new-instance v1, LD1/u;

    .line 231
    .line 232
    const/4 v2, 0x2

    .line 233
    invoke-direct {v1, v2}, LD1/u;-><init>(I)V

    .line 234
    .line 235
    .line 236
    invoke-static {v6, v1}, LN1/i;->H0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    .line 237
    .line 238
    .line 239
    move-result-object v1

    .line 240
    return-object v1
.end method

.method public C(Ljava/lang/String;)V
    .locals 3

    .line 1
    const-string v0, "url"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v0, "ws:"

    .line 7
    .line 8
    const/4 v1, 0x1

    .line 9
    invoke-static {p1, v0, v1}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const-string v2, "this as java.lang.String).substring(startIndex)"

    .line 14
    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    const/4 v0, 0x3

    .line 18
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-static {p1, v2}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    const-string v0, "http:"

    .line 26
    .line 27
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    goto :goto_0

    .line 32
    :cond_0
    const-string v0, "wss:"

    .line 33
    .line 34
    invoke-static {p1, v0, v1}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-eqz v0, :cond_1

    .line 39
    .line 40
    const/4 v0, 0x4

    .line 41
    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    invoke-static {p1, v2}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    const-string v0, "https:"

    .line 49
    .line 50
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    :cond_1
    :goto_0
    const-string v0, "<this>"

    .line 55
    .line 56
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    new-instance v0, Lq2/m;

    .line 60
    .line 61
    invoke-direct {v0}, Lq2/m;-><init>()V

    .line 62
    .line 63
    .line 64
    const/4 v1, 0x0

    .line 65
    invoke-virtual {v0, v1, p1}, Lq2/m;->e(Lq2/n;Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0}, Lq2/m;->b()Lq2/n;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    iput-object p1, p0, LB/g;->i:Ljava/lang/Object;

    .line 73
    .line 74
    return-void
.end method

.method public D(ILS1/c;)Ljava/lang/Object;
    .locals 20

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    instance-of v4, v1, LD1/P;

    .line 8
    .line 9
    if-eqz v4, :cond_0

    .line 10
    .line 11
    move-object v4, v1

    .line 12
    check-cast v4, LD1/P;

    .line 13
    .line 14
    iget v5, v4, LD1/P;->n:I

    .line 15
    .line 16
    const/high16 v6, -0x80000000

    .line 17
    .line 18
    and-int v7, v5, v6

    .line 19
    .line 20
    if-eqz v7, :cond_0

    .line 21
    .line 22
    sub-int/2addr v5, v6

    .line 23
    iput v5, v4, LD1/P;->n:I

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    new-instance v4, LD1/P;

    .line 27
    .line 28
    invoke-direct {v4, v0, v1}, LD1/P;-><init>(LB/g;LS1/c;)V

    .line 29
    .line 30
    .line 31
    :goto_0
    iget-object v1, v4, LD1/P;->l:Ljava/lang/Object;

    .line 32
    .line 33
    sget-object v5, LR1/a;->g:LR1/a;

    .line 34
    .line 35
    iget v6, v4, LD1/P;->n:I

    .line 36
    .line 37
    if-eqz v6, :cond_2

    .line 38
    .line 39
    if-ne v6, v3, :cond_1

    .line 40
    .line 41
    iget v3, v4, LD1/P;->k:I

    .line 42
    .line 43
    iget-object v4, v4, LD1/P;->j:LB/g;

    .line 44
    .line 45
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    move v7, v3

    .line 49
    goto :goto_1

    .line 50
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 51
    .line 52
    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 53
    .line 54
    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    throw v1

    .line 58
    :cond_2
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    new-instance v6, LM1/e;

    .line 66
    .line 67
    const-string v7, "vod_id"

    .line 68
    .line 69
    invoke-direct {v6, v7, v1}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 70
    .line 71
    .line 72
    new-array v1, v3, [LM1/e;

    .line 73
    .line 74
    aput-object v6, v1, v2

    .line 75
    .line 76
    iput-object v0, v4, LD1/P;->j:LB/g;

    .line 77
    .line 78
    move/from16 v6, p1

    .line 79
    .line 80
    iput v6, v4, LD1/P;->k:I

    .line 81
    .line 82
    iput v3, v4, LD1/P;->n:I

    .line 83
    .line 84
    const-string v3, "get_vod_info"

    .line 85
    .line 86
    invoke-virtual {v0, v3, v1, v4}, LB/g;->i(Ljava/lang/String;[LM1/e;LS1/c;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    if-ne v1, v5, :cond_3

    .line 91
    .line 92
    return-object v5

    .line 93
    :cond_3
    move-object v4, v0

    .line 94
    move v7, v6

    .line 95
    :goto_1
    check-cast v1, Ljava/lang/String;

    .line 96
    .line 97
    invoke-static {v1}, Lh2/g;->X0(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 98
    .line 99
    .line 100
    move-result-object v1

    .line 101
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v1

    .line 105
    const-string v3, "{"

    .line 106
    .line 107
    invoke-static {v1, v3, v2}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 108
    .line 109
    .line 110
    move-result v3

    .line 111
    if-eqz v3, :cond_4

    .line 112
    .line 113
    new-instance v3, Lorg/json/JSONObject;

    .line 114
    .line 115
    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    goto :goto_2

    .line 119
    :cond_4
    new-instance v3, Lorg/json/JSONObject;

    .line 120
    .line 121
    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 122
    .line 123
    .line 124
    :goto_2
    const-string v1, "info"

    .line 125
    .line 126
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 127
    .line 128
    .line 129
    move-result-object v1

    .line 130
    if-nez v1, :cond_5

    .line 131
    .line 132
    new-instance v1, Lorg/json/JSONObject;

    .line 133
    .line 134
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 135
    .line 136
    .line 137
    :cond_5
    const-string v5, "movie_data"

    .line 138
    .line 139
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 140
    .line 141
    .line 142
    move-result-object v3

    .line 143
    if-nez v3, :cond_6

    .line 144
    .line 145
    new-instance v3, Lorg/json/JSONObject;

    .line 146
    .line 147
    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 148
    .line 149
    .line 150
    :cond_6
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 151
    .line 152
    .line 153
    const-string v4, "name"

    .line 154
    .line 155
    invoke-static {v3, v4}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v5

    .line 159
    if-nez v5, :cond_8

    .line 160
    .line 161
    invoke-static {v1, v4}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v4

    .line 165
    if-nez v4, :cond_7

    .line 166
    .line 167
    const-string v4, ""

    .line 168
    .line 169
    :cond_7
    move-object v8, v4

    .line 170
    goto :goto_3

    .line 171
    :cond_8
    move-object v8, v5

    .line 172
    :goto_3
    const-string v4, "movie_image"

    .line 173
    .line 174
    invoke-static {v1, v4}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 175
    .line 176
    .line 177
    move-result-object v4

    .line 178
    if-nez v4, :cond_9

    .line 179
    .line 180
    const-string v4, "cover_big"

    .line 181
    .line 182
    invoke-static {v1, v4}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v4

    .line 186
    :cond_9
    move-object v9, v4

    .line 187
    invoke-static {v1}, LB/g;->o(Lorg/json/JSONObject;)Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object v10

    .line 191
    const-string v4, "plot"

    .line 192
    .line 193
    invoke-static {v1, v4}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object v4

    .line 197
    if-nez v4, :cond_a

    .line 198
    .line 199
    const-string v4, "description"

    .line 200
    .line 201
    invoke-static {v1, v4}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v4

    .line 205
    :cond_a
    move-object v11, v4

    .line 206
    const-string v4, "cast"

    .line 207
    .line 208
    invoke-static {v1, v4}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v4

    .line 212
    if-nez v4, :cond_b

    .line 213
    .line 214
    const-string v4, "actors"

    .line 215
    .line 216
    invoke-static {v1, v4}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 217
    .line 218
    .line 219
    move-result-object v4

    .line 220
    :cond_b
    move-object v12, v4

    .line 221
    const-string v4, "director"

    .line 222
    .line 223
    invoke-static {v1, v4}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 224
    .line 225
    .line 226
    move-result-object v13

    .line 227
    const-string v4, "genre"

    .line 228
    .line 229
    invoke-static {v1, v4}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v14

    .line 233
    const-string v4, "releasedate"

    .line 234
    .line 235
    invoke-static {v1, v4}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 236
    .line 237
    .line 238
    move-result-object v4

    .line 239
    if-nez v4, :cond_c

    .line 240
    .line 241
    const-string v4, "release_date"

    .line 242
    .line 243
    invoke-static {v1, v4}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 244
    .line 245
    .line 246
    move-result-object v4

    .line 247
    if-nez v4, :cond_c

    .line 248
    .line 249
    const-string v4, "year"

    .line 250
    .line 251
    invoke-static {v1, v4}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 252
    .line 253
    .line 254
    move-result-object v4

    .line 255
    :cond_c
    const/4 v5, 0x0

    .line 256
    if-eqz v4, :cond_d

    .line 257
    .line 258
    const/4 v6, 0x4

    .line 259
    invoke-static {v6, v4}, Lh2/g;->W0(ILjava/lang/String;)Ljava/lang/String;

    .line 260
    .line 261
    .line 262
    move-result-object v4

    .line 263
    move-object v15, v4

    .line 264
    goto :goto_4

    .line 265
    :cond_d
    move-object v15, v5

    .line 266
    :goto_4
    const-string v4, "duration_secs"

    .line 267
    .line 268
    invoke-static {v1, v4, v2}, LB/g;->r(Lorg/json/JSONObject;Ljava/lang/String;I)I

    .line 269
    .line 270
    .line 271
    move-result v2

    .line 272
    new-instance v4, Ljava/lang/Integer;

    .line 273
    .line 274
    invoke-direct {v4, v2}, Ljava/lang/Integer;-><init>(I)V

    .line 275
    .line 276
    .line 277
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    .line 278
    .line 279
    .line 280
    move-result v2

    .line 281
    if-lez v2, :cond_e

    .line 282
    .line 283
    move-object v5, v4

    .line 284
    :cond_e
    if-eqz v5, :cond_f

    .line 285
    .line 286
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 287
    .line 288
    .line 289
    move-result v2

    .line 290
    :goto_5
    move/from16 v16, v2

    .line 291
    .line 292
    goto :goto_6

    .line 293
    :cond_f
    const-string v2, "duration"

    .line 294
    .line 295
    invoke-static {v1, v2}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 296
    .line 297
    .line 298
    move-result-object v2

    .line 299
    invoke-static {v2}, LB/g;->x(Ljava/lang/String;)I

    .line 300
    .line 301
    .line 302
    move-result v2

    .line 303
    goto :goto_5

    .line 304
    :goto_6
    invoke-static {v1}, LB/g;->m(Lorg/json/JSONObject;)D

    .line 305
    .line 306
    .line 307
    move-result-wide v17

    .line 308
    const-string v1, "container_extension"

    .line 309
    .line 310
    invoke-static {v3, v1}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 311
    .line 312
    .line 313
    move-result-object v1

    .line 314
    if-nez v1, :cond_10

    .line 315
    .line 316
    const-string v1, "mp4"

    .line 317
    .line 318
    :cond_10
    move-object/from16 v19, v1

    .line 319
    .line 320
    new-instance v1, LD1/H;

    .line 321
    .line 322
    move-object v6, v1

    .line 323
    invoke-direct/range {v6 .. v19}, LD1/H;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IDLjava/lang/String;)V

    .line 324
    .line 325
    .line 326
    return-object v1
.end method

.method public E(LS1/c;)Ljava/io/Serializable;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    instance-of v2, v1, LD1/Q;

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    move-object v2, v1

    .line 10
    check-cast v2, LD1/Q;

    .line 11
    .line 12
    iget v3, v2, LD1/Q;->n:I

    .line 13
    .line 14
    const/high16 v4, -0x80000000

    .line 15
    .line 16
    and-int v5, v3, v4

    .line 17
    .line 18
    if-eqz v5, :cond_0

    .line 19
    .line 20
    sub-int/2addr v3, v4

    .line 21
    iput v3, v2, LD1/Q;->n:I

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v2, LD1/Q;

    .line 25
    .line 26
    invoke-direct {v2, v0, v1}, LD1/Q;-><init>(LB/g;LS1/c;)V

    .line 27
    .line 28
    .line 29
    :goto_0
    iget-object v1, v2, LD1/Q;->l:Ljava/lang/Object;

    .line 30
    .line 31
    sget-object v3, LR1/a;->g:LR1/a;

    .line 32
    .line 33
    iget v4, v2, LD1/Q;->n:I

    .line 34
    .line 35
    const/4 v5, 0x1

    .line 36
    const/4 v6, 0x0

    .line 37
    if-eqz v4, :cond_2

    .line 38
    .line 39
    if-ne v4, v5, :cond_1

    .line 40
    .line 41
    iget-object v3, v2, LD1/Q;->k:LB/g;

    .line 42
    .line 43
    iget-object v2, v2, LD1/Q;->j:LB/g;

    .line 44
    .line 45
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 50
    .line 51
    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 52
    .line 53
    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    throw v1

    .line 57
    :cond_2
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    new-array v1, v6, [LM1/e;

    .line 61
    .line 62
    iput-object v0, v2, LD1/Q;->j:LB/g;

    .line 63
    .line 64
    iput-object v0, v2, LD1/Q;->k:LB/g;

    .line 65
    .line 66
    iput v5, v2, LD1/Q;->n:I

    .line 67
    .line 68
    const-string v4, "get_vod_streams"

    .line 69
    .line 70
    invoke-virtual {v0, v4, v1, v2}, LB/g;->i(Ljava/lang/String;[LM1/e;LS1/c;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    if-ne v1, v3, :cond_3

    .line 75
    .line 76
    return-object v3

    .line 77
    :cond_3
    move-object v2, v0

    .line 78
    move-object v3, v2

    .line 79
    :goto_1
    check-cast v1, Ljava/lang/String;

    .line 80
    .line 81
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 82
    .line 83
    .line 84
    invoke-static {v1}, LB/g;->w(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 85
    .line 86
    .line 87
    move-result-object v1

    .line 88
    new-instance v3, Ljava/util/ArrayList;

    .line 89
    .line 90
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    .line 91
    .line 92
    .line 93
    move-result v4

    .line 94
    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    .line 98
    .line 99
    .line 100
    move-result v4

    .line 101
    :goto_2
    if-ge v6, v4, :cond_9

    .line 102
    .line 103
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 104
    .line 105
    .line 106
    move-result-object v5

    .line 107
    if-nez v5, :cond_4

    .line 108
    .line 109
    goto :goto_4

    .line 110
    :cond_4
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 111
    .line 112
    .line 113
    const-string v7, "stream_id"

    .line 114
    .line 115
    const/4 v8, -0x1

    .line 116
    invoke-static {v5, v7, v8}, LB/g;->r(Lorg/json/JSONObject;Ljava/lang/String;I)I

    .line 117
    .line 118
    .line 119
    move-result v10

    .line 120
    if-gez v10, :cond_5

    .line 121
    .line 122
    const/4 v5, 0x0

    .line 123
    goto :goto_3

    .line 124
    :cond_5
    new-instance v7, LD1/q;

    .line 125
    .line 126
    const-string v8, "name"

    .line 127
    .line 128
    invoke-static {v5, v8}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object v8

    .line 132
    if-nez v8, :cond_6

    .line 133
    .line 134
    const-string v8, "Pel\u00edcula "

    .line 135
    .line 136
    invoke-static {v10, v8}, LE/h;->k(ILjava/lang/String;)Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v8

    .line 140
    :cond_6
    move-object v11, v8

    .line 141
    const-string v8, "stream_icon"

    .line 142
    .line 143
    invoke-static {v5, v8}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v12

    .line 147
    const-string v8, "category_id"

    .line 148
    .line 149
    invoke-static {v5, v8}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v13

    .line 153
    invoke-static {v5}, LB/g;->m(Lorg/json/JSONObject;)D

    .line 154
    .line 155
    .line 156
    move-result-wide v14

    .line 157
    const-string v8, "added"

    .line 158
    .line 159
    invoke-static {v5, v8}, LB/g;->u(Lorg/json/JSONObject;Ljava/lang/String;)J

    .line 160
    .line 161
    .line 162
    move-result-wide v16

    .line 163
    const-string v8, "container_extension"

    .line 164
    .line 165
    invoke-static {v5, v8}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 166
    .line 167
    .line 168
    move-result-object v5

    .line 169
    if-nez v5, :cond_7

    .line 170
    .line 171
    const-string v5, "mp4"

    .line 172
    .line 173
    :cond_7
    move-object/from16 v18, v5

    .line 174
    .line 175
    move-object v9, v7

    .line 176
    invoke-direct/range {v9 .. v18}, LD1/q;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;DJLjava/lang/String;)V

    .line 177
    .line 178
    .line 179
    move-object v5, v7

    .line 180
    :goto_3
    if-eqz v5, :cond_8

    .line 181
    .line 182
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 183
    .line 184
    .line 185
    :cond_8
    :goto_4
    add-int/lit8 v6, v6, 0x1

    .line 186
    .line 187
    goto :goto_2

    .line 188
    :cond_9
    return-object v3
.end method

.method public a(J)I
    .locals 2

    .line 1
    iget-object v0, p0, LB/g;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, [J

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-static {v0, p1, p2, v1}, LY/x;->a([JJZ)I

    .line 7
    .line 8
    .line 9
    move-result p1

    .line 10
    array-length p2, v0

    .line 11
    if-ge p1, p2, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 p1, -0x1

    .line 15
    :goto_0
    return p1
.end method

.method public b(Lr1/f;Ljava/lang/Class;)V
    .locals 2

    .line 1
    iget-object v0, p0, LB/g;->k:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    new-instance v1, LM1/e;

    .line 6
    .line 7
    invoke-direct {v1, p1, p2}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public c(Lu1/a;Ljava/lang/Class;)V
    .locals 2

    .line 1
    iget-object v0, p0, LB/g;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    new-instance v1, LM1/e;

    .line 6
    .line 7
    invoke-direct {v1, p1, p2}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public e(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    const-string v0, "value"

    .line 2
    .line 3
    invoke-static {p2, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, LB/g;->j:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Lp0/c;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    invoke-static {p1}, Lj/e;->c(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-static {p2, p1}, Lj/e;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, p1, p2}, Lp0/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public f()Le0/d;
    .locals 7

    .line 1
    iget-object v0, p0, LB/g;->i:Ljava/lang/Object;

    .line 2
    .line 3
    move-object v2, v0

    .line 4
    check-cast v2, Lq2/n;

    .line 5
    .line 6
    if-eqz v2, :cond_1

    .line 7
    .line 8
    iget-object v0, p0, LB/g;->h:Ljava/lang/Object;

    .line 9
    .line 10
    move-object v3, v0

    .line 11
    check-cast v3, Ljava/lang/String;

    .line 12
    .line 13
    iget-object v0, p0, LB/g;->j:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v0, Lp0/c;

    .line 16
    .line 17
    invoke-virtual {v0}, Lp0/c;->h()Lq2/l;

    .line 18
    .line 19
    .line 20
    move-result-object v4

    .line 21
    iget-object v0, p0, LB/g;->k:Ljava/lang/Object;

    .line 22
    .line 23
    move-object v5, v0

    .line 24
    check-cast v5, Lq2/t;

    .line 25
    .line 26
    iget-object v0, p0, LB/g;->l:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v0, Ljava/util/LinkedHashMap;

    .line 29
    .line 30
    sget-object v1, Lr2/b;->a:[B

    .line 31
    .line 32
    const-string v1, "<this>"

    .line 33
    .line 34
    invoke-static {v0, v1}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    if-eqz v1, :cond_0

    .line 42
    .line 43
    sget-object v0, LN1/s;->g:LN1/s;

    .line 44
    .line 45
    :goto_0
    move-object v6, v0

    .line 46
    goto :goto_1

    .line 47
    :cond_0
    new-instance v1, Ljava/util/LinkedHashMap;

    .line 48
    .line 49
    invoke-direct {v1, v0}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 50
    .line 51
    .line 52
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    const-string v1, "{\n    Collections.unmodi\u2026(LinkedHashMap(this))\n  }"

    .line 57
    .line 58
    invoke-static {v0, v1}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    goto :goto_0

    .line 62
    :goto_1
    new-instance v0, Le0/d;

    .line 63
    .line 64
    move-object v1, v0

    .line 65
    invoke-direct/range {v1 .. v6}, Le0/d;-><init>(Lq2/n;Ljava/lang/String;Lq2/l;Lq2/t;Ljava/util/Map;)V

    .line 66
    .line 67
    .line 68
    return-object v0

    .line 69
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 70
    .line 71
    const-string v1, "url == null"

    .line 72
    .line 73
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    throw v0
.end method

.method public g(Lq2/c;)V
    .locals 2

    .line 1
    const-string v0, "cacheControl"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Lq2/c;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    const-string v1, "Cache-Control"

    .line 15
    .line 16
    if-nez v0, :cond_0

    .line 17
    .line 18
    iget-object p1, p0, LB/g;->j:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p1, Lp0/c;

    .line 21
    .line 22
    invoke-virtual {p1, v1}, Lp0/c;->j(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    invoke-virtual {p0, v1, p1}, LB/g;->p(Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    :goto_0
    return-void
.end method

.method public h(J)Ljava/util/List;
    .locals 32

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, LB/g;->h:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, LY0/c;

    .line 6
    .line 7
    new-instance v9, Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 10
    .line 11
    .line 12
    iget-object v2, v1, LY0/c;->h:Ljava/lang/String;

    .line 13
    .line 14
    move-wide/from16 v10, p1

    .line 15
    .line 16
    invoke-virtual {v1, v10, v11, v2, v9}, LY0/c;->g(JLjava/lang/String;Ljava/util/ArrayList;)V

    .line 17
    .line 18
    .line 19
    new-instance v12, Ljava/util/TreeMap;

    .line 20
    .line 21
    invoke-direct {v12}, Ljava/util/TreeMap;-><init>()V

    .line 22
    .line 23
    .line 24
    const/4 v5, 0x0

    .line 25
    iget-object v6, v1, LY0/c;->h:Ljava/lang/String;

    .line 26
    .line 27
    move-object v2, v1

    .line 28
    move-wide/from16 v3, p1

    .line 29
    .line 30
    move-object v7, v12

    .line 31
    invoke-virtual/range {v2 .. v7}, LY0/c;->i(JZLjava/lang/String;Ljava/util/TreeMap;)V

    .line 32
    .line 33
    .line 34
    iget-object v2, v0, LB/g;->k:Ljava/lang/Object;

    .line 35
    .line 36
    move-object v13, v2

    .line 37
    check-cast v13, Ljava/util/HashMap;

    .line 38
    .line 39
    iget-object v2, v0, LB/g;->j:Ljava/lang/Object;

    .line 40
    .line 41
    move-object v5, v2

    .line 42
    check-cast v5, Ljava/util/Map;

    .line 43
    .line 44
    iget-object v7, v1, LY0/c;->h:Ljava/lang/String;

    .line 45
    .line 46
    move-object v2, v1

    .line 47
    move-object v6, v13

    .line 48
    move-object v8, v12

    .line 49
    invoke-virtual/range {v2 .. v8}, LY0/c;->h(JLjava/util/Map;Ljava/util/HashMap;Ljava/lang/String;Ljava/util/TreeMap;)V

    .line 50
    .line 51
    .line 52
    new-instance v1, Ljava/util/ArrayList;

    .line 53
    .line 54
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v9}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 58
    .line 59
    .line 60
    move-result-object v2

    .line 61
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 62
    .line 63
    .line 64
    move-result v3

    .line 65
    const/4 v4, 0x0

    .line 66
    if-eqz v3, :cond_1

    .line 67
    .line 68
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v3

    .line 72
    check-cast v3, Landroid/util/Pair;

    .line 73
    .line 74
    iget-object v5, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 75
    .line 76
    iget-object v6, v0, LB/g;->l:Ljava/lang/Object;

    .line 77
    .line 78
    check-cast v6, Ljava/util/HashMap;

    .line 79
    .line 80
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v5

    .line 84
    check-cast v5, Ljava/lang/String;

    .line 85
    .line 86
    if-nez v5, :cond_0

    .line 87
    .line 88
    goto :goto_0

    .line 89
    :cond_0
    invoke-static {v5, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 90
    .line 91
    .line 92
    move-result-object v5

    .line 93
    array-length v6, v5

    .line 94
    invoke-static {v5, v4, v6}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    .line 95
    .line 96
    .line 97
    move-result-object v18

    .line 98
    iget-object v3, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 99
    .line 100
    invoke-virtual {v13, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v3

    .line 104
    check-cast v3, LY0/f;

    .line 105
    .line 106
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 107
    .line 108
    .line 109
    new-instance v4, LX/b;

    .line 110
    .line 111
    move-object v14, v4

    .line 112
    const/16 v28, 0x0

    .line 113
    .line 114
    const/high16 v29, -0x1000000

    .line 115
    .line 116
    const/16 v16, 0x0

    .line 117
    .line 118
    move-object/from16 v15, v16

    .line 119
    .line 120
    move-object/from16 v17, v16

    .line 121
    .line 122
    iget v5, v3, LY0/f;->c:F

    .line 123
    .line 124
    move/from16 v19, v5

    .line 125
    .line 126
    const/16 v20, 0x0

    .line 127
    .line 128
    iget v5, v3, LY0/f;->e:I

    .line 129
    .line 130
    move/from16 v21, v5

    .line 131
    .line 132
    iget v5, v3, LY0/f;->b:F

    .line 133
    .line 134
    move/from16 v22, v5

    .line 135
    .line 136
    const/16 v23, 0x0

    .line 137
    .line 138
    const/high16 v24, -0x80000000

    .line 139
    .line 140
    const v25, -0x800001

    .line 141
    .line 142
    .line 143
    iget v5, v3, LY0/f;->f:F

    .line 144
    .line 145
    move/from16 v26, v5

    .line 146
    .line 147
    iget v5, v3, LY0/f;->g:F

    .line 148
    .line 149
    move/from16 v27, v5

    .line 150
    .line 151
    iget v3, v3, LY0/f;->j:I

    .line 152
    .line 153
    move/from16 v30, v3

    .line 154
    .line 155
    const/16 v31, 0x0

    .line 156
    .line 157
    invoke-direct/range {v14 .. v31}, LX/b;-><init>(Ljava/lang/CharSequence;Landroid/text/Layout$Alignment;Landroid/text/Layout$Alignment;Landroid/graphics/Bitmap;FIIFIIFFFZIIF)V

    .line 158
    .line 159
    .line 160
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 161
    .line 162
    .line 163
    goto :goto_0

    .line 164
    :cond_1
    invoke-virtual {v12}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    .line 165
    .line 166
    .line 167
    move-result-object v2

    .line 168
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 169
    .line 170
    .line 171
    move-result-object v2

    .line 172
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 173
    .line 174
    .line 175
    move-result v3

    .line 176
    if-eqz v3, :cond_d

    .line 177
    .line 178
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 179
    .line 180
    .line 181
    move-result-object v3

    .line 182
    check-cast v3, Ljava/util/Map$Entry;

    .line 183
    .line 184
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object v5

    .line 188
    invoke-virtual {v13, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    move-result-object v5

    .line 192
    check-cast v5, LY0/f;

    .line 193
    .line 194
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 195
    .line 196
    .line 197
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 198
    .line 199
    .line 200
    move-result-object v3

    .line 201
    check-cast v3, LX/a;

    .line 202
    .line 203
    iget-object v6, v3, LX/a;->a:Ljava/lang/CharSequence;

    .line 204
    .line 205
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 206
    .line 207
    .line 208
    check-cast v6, Landroid/text/SpannableStringBuilder;

    .line 209
    .line 210
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 211
    .line 212
    .line 213
    move-result v7

    .line 214
    const-class v8, LY0/a;

    .line 215
    .line 216
    invoke-virtual {v6, v4, v7, v8}, Landroid/text/SpannableStringBuilder;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v7

    .line 220
    check-cast v7, [LY0/a;

    .line 221
    .line 222
    array-length v8, v7

    .line 223
    const/4 v9, 0x0

    .line 224
    :goto_2
    if-ge v9, v8, :cond_2

    .line 225
    .line 226
    aget-object v10, v7, v9

    .line 227
    .line 228
    invoke-virtual {v6, v10}, Landroid/text/SpannableStringBuilder;->getSpanStart(Ljava/lang/Object;)I

    .line 229
    .line 230
    .line 231
    move-result v11

    .line 232
    invoke-virtual {v6, v10}, Landroid/text/SpannableStringBuilder;->getSpanEnd(Ljava/lang/Object;)I

    .line 233
    .line 234
    .line 235
    move-result v10

    .line 236
    const-string v12, ""

    .line 237
    .line 238
    invoke-virtual {v6, v11, v10, v12}, Landroid/text/SpannableStringBuilder;->replace(IILjava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 239
    .line 240
    .line 241
    add-int/lit8 v9, v9, 0x1

    .line 242
    .line 243
    goto :goto_2

    .line 244
    :cond_2
    const/4 v7, 0x0

    .line 245
    :goto_3
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 246
    .line 247
    .line 248
    move-result v8

    .line 249
    const/16 v9, 0x20

    .line 250
    .line 251
    if-ge v7, v8, :cond_5

    .line 252
    .line 253
    invoke-virtual {v6, v7}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 254
    .line 255
    .line 256
    move-result v8

    .line 257
    if-ne v8, v9, :cond_4

    .line 258
    .line 259
    add-int/lit8 v8, v7, 0x1

    .line 260
    .line 261
    move v10, v8

    .line 262
    :goto_4
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 263
    .line 264
    .line 265
    move-result v11

    .line 266
    if-ge v10, v11, :cond_3

    .line 267
    .line 268
    invoke-virtual {v6, v10}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 269
    .line 270
    .line 271
    move-result v11

    .line 272
    if-ne v11, v9, :cond_3

    .line 273
    .line 274
    add-int/lit8 v10, v10, 0x1

    .line 275
    .line 276
    goto :goto_4

    .line 277
    :cond_3
    sub-int/2addr v10, v8

    .line 278
    if-lez v10, :cond_4

    .line 279
    .line 280
    add-int/2addr v10, v7

    .line 281
    invoke-virtual {v6, v7, v10}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    .line 282
    .line 283
    .line 284
    :cond_4
    add-int/lit8 v7, v7, 0x1

    .line 285
    .line 286
    goto :goto_3

    .line 287
    :cond_5
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 288
    .line 289
    .line 290
    move-result v7

    .line 291
    const/4 v8, 0x1

    .line 292
    if-lez v7, :cond_6

    .line 293
    .line 294
    invoke-virtual {v6, v4}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 295
    .line 296
    .line 297
    move-result v7

    .line 298
    if-ne v7, v9, :cond_6

    .line 299
    .line 300
    invoke-virtual {v6, v4, v8}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    .line 301
    .line 302
    .line 303
    :cond_6
    const/4 v7, 0x0

    .line 304
    :goto_5
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 305
    .line 306
    .line 307
    move-result v10

    .line 308
    sub-int/2addr v10, v8

    .line 309
    const/16 v11, 0xa

    .line 310
    .line 311
    if-ge v7, v10, :cond_8

    .line 312
    .line 313
    invoke-virtual {v6, v7}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 314
    .line 315
    .line 316
    move-result v10

    .line 317
    if-ne v10, v11, :cond_7

    .line 318
    .line 319
    add-int/lit8 v10, v7, 0x1

    .line 320
    .line 321
    invoke-virtual {v6, v10}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 322
    .line 323
    .line 324
    move-result v11

    .line 325
    if-ne v11, v9, :cond_7

    .line 326
    .line 327
    add-int/lit8 v11, v7, 0x2

    .line 328
    .line 329
    invoke-virtual {v6, v10, v11}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    .line 330
    .line 331
    .line 332
    :cond_7
    add-int/lit8 v7, v7, 0x1

    .line 333
    .line 334
    goto :goto_5

    .line 335
    :cond_8
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 336
    .line 337
    .line 338
    move-result v7

    .line 339
    if-lez v7, :cond_9

    .line 340
    .line 341
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 342
    .line 343
    .line 344
    move-result v7

    .line 345
    sub-int/2addr v7, v8

    .line 346
    invoke-virtual {v6, v7}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 347
    .line 348
    .line 349
    move-result v7

    .line 350
    if-ne v7, v9, :cond_9

    .line 351
    .line 352
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 353
    .line 354
    .line 355
    move-result v7

    .line 356
    sub-int/2addr v7, v8

    .line 357
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 358
    .line 359
    .line 360
    move-result v10

    .line 361
    invoke-virtual {v6, v7, v10}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    .line 362
    .line 363
    .line 364
    :cond_9
    const/4 v7, 0x0

    .line 365
    :goto_6
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 366
    .line 367
    .line 368
    move-result v10

    .line 369
    sub-int/2addr v10, v8

    .line 370
    if-ge v7, v10, :cond_b

    .line 371
    .line 372
    invoke-virtual {v6, v7}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 373
    .line 374
    .line 375
    move-result v10

    .line 376
    if-ne v10, v9, :cond_a

    .line 377
    .line 378
    add-int/lit8 v10, v7, 0x1

    .line 379
    .line 380
    invoke-virtual {v6, v10}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 381
    .line 382
    .line 383
    move-result v12

    .line 384
    if-ne v12, v11, :cond_a

    .line 385
    .line 386
    invoke-virtual {v6, v7, v10}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    .line 387
    .line 388
    .line 389
    :cond_a
    add-int/lit8 v7, v7, 0x1

    .line 390
    .line 391
    goto :goto_6

    .line 392
    :cond_b
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 393
    .line 394
    .line 395
    move-result v7

    .line 396
    if-lez v7, :cond_c

    .line 397
    .line 398
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 399
    .line 400
    .line 401
    move-result v7

    .line 402
    sub-int/2addr v7, v8

    .line 403
    invoke-virtual {v6, v7}, Landroid/text/SpannableStringBuilder;->charAt(I)C

    .line 404
    .line 405
    .line 406
    move-result v7

    .line 407
    if-ne v7, v11, :cond_c

    .line 408
    .line 409
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 410
    .line 411
    .line 412
    move-result v7

    .line 413
    sub-int/2addr v7, v8

    .line 414
    invoke-virtual {v6}, Landroid/text/SpannableStringBuilder;->length()I

    .line 415
    .line 416
    .line 417
    move-result v8

    .line 418
    invoke-virtual {v6, v7, v8}, Landroid/text/SpannableStringBuilder;->delete(II)Landroid/text/SpannableStringBuilder;

    .line 419
    .line 420
    .line 421
    :cond_c
    iget v6, v5, LY0/f;->c:F

    .line 422
    .line 423
    iput v6, v3, LX/a;->e:F

    .line 424
    .line 425
    iget v6, v5, LY0/f;->d:I

    .line 426
    .line 427
    iput v6, v3, LX/a;->f:I

    .line 428
    .line 429
    iget v6, v5, LY0/f;->e:I

    .line 430
    .line 431
    iput v6, v3, LX/a;->g:I

    .line 432
    .line 433
    iget v6, v5, LY0/f;->b:F

    .line 434
    .line 435
    iput v6, v3, LX/a;->h:F

    .line 436
    .line 437
    iget v6, v5, LY0/f;->f:F

    .line 438
    .line 439
    iput v6, v3, LX/a;->l:F

    .line 440
    .line 441
    iget v6, v5, LY0/f;->i:F

    .line 442
    .line 443
    iput v6, v3, LX/a;->k:F

    .line 444
    .line 445
    iget v6, v5, LY0/f;->h:I

    .line 446
    .line 447
    iput v6, v3, LX/a;->j:I

    .line 448
    .line 449
    iget v5, v5, LY0/f;->j:I

    .line 450
    .line 451
    iput v5, v3, LX/a;->p:I

    .line 452
    .line 453
    invoke-virtual {v3}, LX/a;->a()LX/b;

    .line 454
    .line 455
    .line 456
    move-result-object v3

    .line 457
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 458
    .line 459
    .line 460
    goto/16 :goto_1

    .line 461
    .line 462
    :cond_d
    return-object v1
.end method

.method public i(Ljava/lang/String;[LM1/e;LS1/c;)Ljava/lang/Object;
    .locals 3

    .line 1
    sget-object v0, Li2/C;->a:Lo2/e;

    .line 2
    .line 3
    sget-object v0, Lo2/d;->i:Lo2/d;

    .line 4
    .line 5
    new-instance v1, LD1/I;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    invoke-direct {v1, p0, p1, p2, v2}, LD1/I;-><init>(LB/g;Ljava/lang/String;[LM1/e;LQ1/d;)V

    .line 9
    .line 10
    .line 11
    invoke-static {v0, v1, p3}, Li2/u;->r(LQ1/i;LY1/p;LQ1/d;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    return-object p1
.end method

.method public j(Ljava/lang/String;LS1/c;)Ljava/io/Serializable;
    .locals 7

    .line 1
    instance-of v0, p2, LD1/J;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, LD1/J;

    .line 7
    .line 8
    iget v1, v0, LD1/J;->n:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, LD1/J;->n:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, LD1/J;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, LD1/J;-><init>(LB/g;LS1/c;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, LD1/J;->l:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, LR1/a;->g:LR1/a;

    .line 28
    .line 29
    iget v2, v0, LD1/J;->n:I

    .line 30
    .line 31
    const/4 v3, 0x1

    .line 32
    const/4 v4, 0x0

    .line 33
    if-eqz v2, :cond_2

    .line 34
    .line 35
    if-ne v2, v3, :cond_1

    .line 36
    .line 37
    iget-object p1, v0, LD1/J;->k:LB/g;

    .line 38
    .line 39
    iget-object v0, v0, LD1/J;->j:LB/g;

    .line 40
    .line 41
    invoke-static {p2}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 46
    .line 47
    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 48
    .line 49
    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    throw p1

    .line 53
    :cond_2
    invoke-static {p2}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    new-array p2, v4, [LM1/e;

    .line 57
    .line 58
    iput-object p0, v0, LD1/J;->j:LB/g;

    .line 59
    .line 60
    iput-object p0, v0, LD1/J;->k:LB/g;

    .line 61
    .line 62
    iput v3, v0, LD1/J;->n:I

    .line 63
    .line 64
    invoke-virtual {p0, p1, p2, v0}, LB/g;->i(Ljava/lang/String;[LM1/e;LS1/c;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    if-ne p2, v1, :cond_3

    .line 69
    .line 70
    return-object v1

    .line 71
    :cond_3
    move-object p1, p0

    .line 72
    move-object v0, p1

    .line 73
    :goto_1
    check-cast p2, Ljava/lang/String;

    .line 74
    .line 75
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 76
    .line 77
    .line 78
    invoke-static {p2}, LB/g;->w(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    new-instance p2, Ljava/util/ArrayList;

    .line 83
    .line 84
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    .line 85
    .line 86
    .line 87
    move-result v1

    .line 88
    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    .line 92
    .line 93
    .line 94
    move-result v1

    .line 95
    :goto_2
    if-ge v4, v1, :cond_8

    .line 96
    .line 97
    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 98
    .line 99
    .line 100
    move-result-object v2

    .line 101
    if-nez v2, :cond_4

    .line 102
    .line 103
    goto :goto_4

    .line 104
    :cond_4
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 105
    .line 106
    .line 107
    const-string v3, "category_id"

    .line 108
    .line 109
    invoke-static {v2, v3}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v3

    .line 113
    if-nez v3, :cond_5

    .line 114
    .line 115
    const/4 v2, 0x0

    .line 116
    goto :goto_3

    .line 117
    :cond_5
    new-instance v5, LD1/k;

    .line 118
    .line 119
    const-string v6, "category_name"

    .line 120
    .line 121
    invoke-static {v2, v6}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v2

    .line 125
    if-nez v2, :cond_6

    .line 126
    .line 127
    const-string v2, "Sin nombre"

    .line 128
    .line 129
    :cond_6
    invoke-direct {v5, v3, v2}, LD1/k;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    move-object v2, v5

    .line 133
    :goto_3
    if-eqz v2, :cond_7

    .line 134
    .line 135
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    .line 137
    .line 138
    :cond_7
    :goto_4
    add-int/lit8 v4, v4, 0x1

    .line 139
    .line 140
    goto :goto_2

    .line 141
    :cond_8
    return-object p2
.end method

.method public k(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    if-eqz p1, :cond_2

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    iget-object v0, p0, LB/g;->l:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v0, Lh2/e;

    .line 13
    .line 14
    invoke-virtual {v0, p1}, Lh2/e;->a(Ljava/lang/String;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-nez v0, :cond_1

    .line 19
    .line 20
    return-object p1

    .line 21
    :cond_1
    const/4 v0, 0x0

    .line 22
    :try_start_0
    invoke-static {p1, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    const-string v1, "decode(...)"

    .line 27
    .line 28
    invoke-static {v0, v1}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    sget-object v1, Lh2/a;->a:Ljava/nio/charset/Charset;

    .line 32
    .line 33
    new-instance v2, Ljava/lang/String;

    .line 34
    .line 35
    invoke-direct {v2, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 36
    .line 37
    .line 38
    invoke-static {v2}, Lh2/g;->X0(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 46
    :catch_0
    return-object p1

    .line 47
    :cond_2
    :goto_0
    const-string p1, ""

    .line 48
    .line 49
    return-object p1
.end method

.method public l(I)J
    .locals 3

    .line 1
    iget-object v0, p0, LB/g;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, [J

    .line 4
    .line 5
    aget-wide v1, v0, p1

    .line 6
    .line 7
    return-wide v1
.end method

.method public p(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    const-string v0, "name"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const-string v0, "value"

    .line 7
    .line 8
    invoke-static {p2, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, LB/g;->j:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, Lp0/c;

    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    invoke-static {p1}, Lj/e;->c(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-static {p2, p1}, Lj/e;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, p1}, Lp0/c;->j(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p1, p2}, Lp0/c;->f(Ljava/lang/String;Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method public q()I
    .locals 1

    .line 1
    iget-object v0, p0, LB/g;->i:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, [J

    .line 4
    .line 5
    array-length v0, v0

    .line 6
    return v0
.end method

.method public s(LS1/c;)Ljava/io/Serializable;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    instance-of v2, v1, LD1/K;

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    move-object v2, v1

    .line 10
    check-cast v2, LD1/K;

    .line 11
    .line 12
    iget v3, v2, LD1/K;->n:I

    .line 13
    .line 14
    const/high16 v4, -0x80000000

    .line 15
    .line 16
    and-int v5, v3, v4

    .line 17
    .line 18
    if-eqz v5, :cond_0

    .line 19
    .line 20
    sub-int/2addr v3, v4

    .line 21
    iput v3, v2, LD1/K;->n:I

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v2, LD1/K;

    .line 25
    .line 26
    invoke-direct {v2, v0, v1}, LD1/K;-><init>(LB/g;LS1/c;)V

    .line 27
    .line 28
    .line 29
    :goto_0
    iget-object v1, v2, LD1/K;->l:Ljava/lang/Object;

    .line 30
    .line 31
    sget-object v3, LR1/a;->g:LR1/a;

    .line 32
    .line 33
    iget v4, v2, LD1/K;->n:I

    .line 34
    .line 35
    const/4 v5, 0x1

    .line 36
    const/4 v6, 0x0

    .line 37
    if-eqz v4, :cond_2

    .line 38
    .line 39
    if-ne v4, v5, :cond_1

    .line 40
    .line 41
    iget-object v3, v2, LD1/K;->k:LB/g;

    .line 42
    .line 43
    iget-object v2, v2, LD1/K;->j:LB/g;

    .line 44
    .line 45
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 50
    .line 51
    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 52
    .line 53
    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    throw v1

    .line 57
    :cond_2
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    new-array v1, v6, [LM1/e;

    .line 61
    .line 62
    iput-object v0, v2, LD1/K;->j:LB/g;

    .line 63
    .line 64
    iput-object v0, v2, LD1/K;->k:LB/g;

    .line 65
    .line 66
    iput v5, v2, LD1/K;->n:I

    .line 67
    .line 68
    const-string v4, "get_live_streams"

    .line 69
    .line 70
    invoke-virtual {v0, v4, v1, v2}, LB/g;->i(Ljava/lang/String;[LM1/e;LS1/c;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    if-ne v1, v3, :cond_3

    .line 75
    .line 76
    return-object v3

    .line 77
    :cond_3
    move-object v2, v0

    .line 78
    move-object v3, v2

    .line 79
    :goto_1
    check-cast v1, Ljava/lang/String;

    .line 80
    .line 81
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 82
    .line 83
    .line 84
    invoke-static {v1}, LB/g;->w(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 85
    .line 86
    .line 87
    move-result-object v1

    .line 88
    new-instance v3, Ljava/util/ArrayList;

    .line 89
    .line 90
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    .line 91
    .line 92
    .line 93
    move-result v4

    .line 94
    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    .line 98
    .line 99
    .line 100
    move-result v4

    .line 101
    const/4 v7, 0x0

    .line 102
    :goto_2
    if-ge v7, v4, :cond_9

    .line 103
    .line 104
    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 105
    .line 106
    .line 107
    move-result-object v8

    .line 108
    if-nez v8, :cond_4

    .line 109
    .line 110
    goto :goto_5

    .line 111
    :cond_4
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 112
    .line 113
    .line 114
    const-string v9, "stream_id"

    .line 115
    .line 116
    const/4 v10, -0x1

    .line 117
    invoke-static {v8, v9, v10}, LB/g;->r(Lorg/json/JSONObject;Ljava/lang/String;I)I

    .line 118
    .line 119
    .line 120
    move-result v12

    .line 121
    if-gez v12, :cond_5

    .line 122
    .line 123
    const/4 v8, 0x0

    .line 124
    goto :goto_4

    .line 125
    :cond_5
    new-instance v9, LD1/n;

    .line 126
    .line 127
    const-string v10, "num"

    .line 128
    .line 129
    invoke-static {v8, v10, v6}, LB/g;->r(Lorg/json/JSONObject;Ljava/lang/String;I)I

    .line 130
    .line 131
    .line 132
    move-result v13

    .line 133
    const-string v10, "name"

    .line 134
    .line 135
    invoke-static {v8, v10}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v10

    .line 139
    if-nez v10, :cond_6

    .line 140
    .line 141
    const-string v10, "Canal "

    .line 142
    .line 143
    invoke-static {v12, v10}, LE/h;->k(ILjava/lang/String;)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v10

    .line 147
    :cond_6
    move-object v14, v10

    .line 148
    const-string v10, "stream_icon"

    .line 149
    .line 150
    invoke-static {v8, v10}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v15

    .line 154
    const-string v10, "category_id"

    .line 155
    .line 156
    invoke-static {v8, v10}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object v16

    .line 160
    const-string v10, "epg_channel_id"

    .line 161
    .line 162
    invoke-static {v8, v10}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object v17

    .line 166
    const-string v10, "tv_archive"

    .line 167
    .line 168
    invoke-static {v8, v10, v6}, LB/g;->r(Lorg/json/JSONObject;Ljava/lang/String;I)I

    .line 169
    .line 170
    .line 171
    move-result v8

    .line 172
    if-ne v8, v5, :cond_7

    .line 173
    .line 174
    const/16 v18, 0x1

    .line 175
    .line 176
    goto :goto_3

    .line 177
    :cond_7
    const/16 v18, 0x0

    .line 178
    .line 179
    :goto_3
    move-object v11, v9

    .line 180
    invoke-direct/range {v11 .. v18}, LD1/n;-><init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 181
    .line 182
    .line 183
    move-object v8, v9

    .line 184
    :goto_4
    if-eqz v8, :cond_8

    .line 185
    .line 186
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 187
    .line 188
    .line 189
    :cond_8
    :goto_5
    add-int/lit8 v7, v7, 0x1

    .line 190
    .line 191
    goto :goto_2

    .line 192
    :cond_9
    return-object v3
.end method

.method public t(LS1/c;)Ljava/lang/Object;
    .locals 13

    .line 1
    instance-of v0, p1, LD1/L;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, LD1/L;

    .line 7
    .line 8
    iget v1, v0, LD1/L;->m:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, LD1/L;->m:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, LD1/L;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, LD1/L;-><init>(LB/g;LS1/c;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, LD1/L;->k:Ljava/lang/Object;

    .line 26
    .line 27
    sget-object v1, LR1/a;->g:LR1/a;

    .line 28
    .line 29
    iget v2, v0, LD1/L;->m:I

    .line 30
    .line 31
    const/4 v3, 0x0

    .line 32
    const/4 v4, 0x1

    .line 33
    const/4 v5, 0x0

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v4, :cond_1

    .line 37
    .line 38
    iget-object v0, v0, LD1/L;->j:LB/g;

    .line 39
    .line 40
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_1
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 45
    .line 46
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 47
    .line 48
    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    throw p1

    .line 52
    :cond_2
    invoke-static {p1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    new-array p1, v3, [LM1/e;

    .line 56
    .line 57
    iput-object p0, v0, LD1/L;->j:LB/g;

    .line 58
    .line 59
    iput v4, v0, LD1/L;->m:I

    .line 60
    .line 61
    invoke-virtual {p0, v5, p1, v0}, LB/g;->i(Ljava/lang/String;[LM1/e;LS1/c;)Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    if-ne p1, v1, :cond_3

    .line 66
    .line 67
    return-object v1

    .line 68
    :cond_3
    move-object v0, p0

    .line 69
    :goto_1
    check-cast p1, Ljava/lang/String;

    .line 70
    .line 71
    invoke-static {p1}, Lh2/g;->X0(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    const-string v1, "{"

    .line 80
    .line 81
    invoke-static {p1, v1, v3}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 82
    .line 83
    .line 84
    move-result v1

    .line 85
    if-eqz v1, :cond_a

    .line 86
    .line 87
    new-instance v1, Lorg/json/JSONObject;

    .line 88
    .line 89
    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    const-string p1, "user_info"

    .line 93
    .line 94
    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    const-string v1, "Usuario o contrase\u00f1a incorrectos"

    .line 99
    .line 100
    if-eqz p1, :cond_9

    .line 101
    .line 102
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 103
    .line 104
    .line 105
    const-string v2, "auth"

    .line 106
    .line 107
    invoke-static {p1, v2, v3}, LB/g;->r(Lorg/json/JSONObject;Ljava/lang/String;I)I

    .line 108
    .line 109
    .line 110
    move-result v2

    .line 111
    if-ne v2, v4, :cond_8

    .line 112
    .line 113
    const-string v1, "username"

    .line 114
    .line 115
    invoke-static {p1, v1}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v1

    .line 119
    if-nez v1, :cond_4

    .line 120
    .line 121
    iget-object v0, v0, LB/g;->h:Ljava/lang/Object;

    .line 122
    .line 123
    move-object v1, v0

    .line 124
    check-cast v1, Ljava/lang/String;

    .line 125
    .line 126
    :cond_4
    move-object v7, v1

    .line 127
    const-string v0, "status"

    .line 128
    .line 129
    invoke-static {p1, v0}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v0

    .line 133
    if-nez v0, :cond_5

    .line 134
    .line 135
    const-string v0, "Active"

    .line 136
    .line 137
    :cond_5
    move-object v8, v0

    .line 138
    const-string v0, "exp_date"

    .line 139
    .line 140
    invoke-static {p1, v0}, LB/g;->u(Lorg/json/JSONObject;Ljava/lang/String;)J

    .line 141
    .line 142
    .line 143
    move-result-wide v0

    .line 144
    new-instance v2, Ljava/lang/Long;

    .line 145
    .line 146
    invoke-direct {v2, v0, v1}, Ljava/lang/Long;-><init>(J)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    .line 150
    .line 151
    .line 152
    move-result-wide v0

    .line 153
    const-wide/16 v9, 0x0

    .line 154
    .line 155
    cmp-long v4, v0, v9

    .line 156
    .line 157
    if-lez v4, :cond_6

    .line 158
    .line 159
    goto :goto_2

    .line 160
    :cond_6
    move-object v2, v5

    .line 161
    :goto_2
    if-eqz v2, :cond_7

    .line 162
    .line 163
    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    .line 164
    .line 165
    .line 166
    move-result-wide v0

    .line 167
    const/16 v2, 0x3e8

    .line 168
    .line 169
    int-to-long v4, v2

    .line 170
    mul-long v0, v0, v4

    .line 171
    .line 172
    new-instance v5, Ljava/lang/Long;

    .line 173
    .line 174
    invoke-direct {v5, v0, v1}, Ljava/lang/Long;-><init>(J)V

    .line 175
    .line 176
    .line 177
    :cond_7
    move-object v9, v5

    .line 178
    const-string v0, "active_cons"

    .line 179
    .line 180
    invoke-static {p1, v0, v3}, LB/g;->r(Lorg/json/JSONObject;Ljava/lang/String;I)I

    .line 181
    .line 182
    .line 183
    move-result v10

    .line 184
    const-string v0, "max_connections"

    .line 185
    .line 186
    invoke-static {p1, v0, v3}, LB/g;->r(Lorg/json/JSONObject;Ljava/lang/String;I)I

    .line 187
    .line 188
    .line 189
    move-result v11

    .line 190
    const-string v0, "is_trial"

    .line 191
    .line 192
    invoke-static {p1, v0}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object p1

    .line 196
    const-string v0, "1"

    .line 197
    .line 198
    invoke-static {p1, v0}, LZ1/g;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 199
    .line 200
    .line 201
    move-result v12

    .line 202
    new-instance p1, LD1/a;

    .line 203
    .line 204
    move-object v6, p1

    .line 205
    invoke-direct/range {v6 .. v12}, LD1/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;IIZ)V

    .line 206
    .line 207
    .line 208
    return-object p1

    .line 209
    :cond_8
    new-instance p1, LD1/S;

    .line 210
    .line 211
    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 212
    .line 213
    .line 214
    throw p1

    .line 215
    :cond_9
    new-instance p1, LD1/S;

    .line 216
    .line 217
    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 218
    .line 219
    .line 220
    throw p1

    .line 221
    :cond_a
    new-instance p1, LD1/S;

    .line 222
    .line 223
    const-string v0, "El servidor no respondi\u00f3 como un panel Xtream Codes"

    .line 224
    .line 225
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 226
    .line 227
    .line 228
    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 6

    .line 1
    iget v0, p0, LB/g;->g:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    return-object v0

    .line 11
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 14
    .line 15
    .line 16
    new-instance v1, Ljava/lang/StringBuilder;

    .line 17
    .line 18
    const-string v2, "FontRequest {mProviderAuthority: "

    .line 19
    .line 20
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    iget-object v2, p0, LB/g;->h:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v2, Ljava/lang/String;

    .line 26
    .line 27
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    const-string v2, ", mProviderPackage: "

    .line 31
    .line 32
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    iget-object v2, p0, LB/g;->i:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast v2, Ljava/lang/String;

    .line 38
    .line 39
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    const-string v2, ", mQuery: "

    .line 43
    .line 44
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    iget-object v2, p0, LB/g;->j:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast v2, Ljava/lang/String;

    .line 50
    .line 51
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    const-string v2, ", mCertificates:"

    .line 55
    .line 56
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    const/4 v1, 0x0

    .line 67
    const/4 v2, 0x0

    .line 68
    :goto_0
    iget-object v3, p0, LB/g;->l:Ljava/lang/Object;

    .line 69
    .line 70
    check-cast v3, Ljava/util/List;

    .line 71
    .line 72
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 73
    .line 74
    .line 75
    move-result v4

    .line 76
    if-ge v2, v4, :cond_1

    .line 77
    .line 78
    const-string v4, " ["

    .line 79
    .line 80
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v3

    .line 87
    check-cast v3, Ljava/util/List;

    .line 88
    .line 89
    const/4 v4, 0x0

    .line 90
    :goto_1
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 91
    .line 92
    .line 93
    move-result v5

    .line 94
    if-ge v4, v5, :cond_0

    .line 95
    .line 96
    const-string v5, " \""

    .line 97
    .line 98
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 99
    .line 100
    .line 101
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v5

    .line 105
    check-cast v5, [B

    .line 106
    .line 107
    invoke-static {v5, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v5

    .line 111
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    const-string v5, "\""

    .line 115
    .line 116
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    add-int/lit8 v4, v4, 0x1

    .line 120
    .line 121
    goto :goto_1

    .line 122
    :cond_0
    const-string v3, " ]"

    .line 123
    .line 124
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 125
    .line 126
    .line 127
    add-int/lit8 v2, v2, 0x1

    .line 128
    .line 129
    goto :goto_0

    .line 130
    :cond_1
    const-string v1, "}mCertificatesArray: 0"

    .line 131
    .line 132
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    .line 134
    .line 135
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    return-object v0

    .line 140
    nop

    .line 141
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public v(Ljava/lang/String;Lq2/t;)V
    .locals 2

    .line 1
    const-string v0, "method"

    .line 2
    .line 3
    invoke-static {p1, v0}, LZ1/g;->e(Ljava/lang/Object;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-lez v0, :cond_3

    .line 11
    .line 12
    const-string v0, "method "

    .line 13
    .line 14
    if-nez p2, :cond_1

    .line 15
    .line 16
    const-string v1, "POST"

    .line 17
    .line 18
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-nez v1, :cond_0

    .line 23
    .line 24
    const-string v1, "PUT"

    .line 25
    .line 26
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-nez v1, :cond_0

    .line 31
    .line 32
    const-string v1, "PATCH"

    .line 33
    .line 34
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    if-nez v1, :cond_0

    .line 39
    .line 40
    const-string v1, "PROPPATCH"

    .line 41
    .line 42
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    if-nez v1, :cond_0

    .line 47
    .line 48
    const-string v1, "REPORT"

    .line 49
    .line 50
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result v1

    .line 54
    if-nez v1, :cond_0

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_0
    const-string p2, " must have a request body."

    .line 58
    .line 59
    invoke-static {v0, p1, p2}, LE/h;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 64
    .line 65
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    throw p2

    .line 73
    :cond_1
    invoke-static {p1}, Li/a;->q(Ljava/lang/String;)Z

    .line 74
    .line 75
    .line 76
    move-result v1

    .line 77
    if-eqz v1, :cond_2

    .line 78
    .line 79
    :goto_0
    iput-object p1, p0, LB/g;->h:Ljava/lang/Object;

    .line 80
    .line 81
    iput-object p2, p0, LB/g;->k:Ljava/lang/Object;

    .line 82
    .line 83
    return-void

    .line 84
    :cond_2
    const-string p2, " must not have a request body."

    .line 85
    .line 86
    invoke-static {v0, p1, p2}, LE/h;->n(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    new-instance p2, Ljava/lang/IllegalArgumentException;

    .line 91
    .line 92
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    throw p2

    .line 100
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 101
    .line 102
    const-string p2, "method.isEmpty() == true"

    .line 103
    .line 104
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    throw p1
.end method

.method public y(LS1/c;)Ljava/io/Serializable;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    instance-of v2, v1, LD1/M;

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    move-object v2, v1

    .line 10
    check-cast v2, LD1/M;

    .line 11
    .line 12
    iget v3, v2, LD1/M;->n:I

    .line 13
    .line 14
    const/high16 v4, -0x80000000

    .line 15
    .line 16
    and-int v5, v3, v4

    .line 17
    .line 18
    if-eqz v5, :cond_0

    .line 19
    .line 20
    sub-int/2addr v3, v4

    .line 21
    iput v3, v2, LD1/M;->n:I

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v2, LD1/M;

    .line 25
    .line 26
    invoke-direct {v2, v0, v1}, LD1/M;-><init>(LB/g;LS1/c;)V

    .line 27
    .line 28
    .line 29
    :goto_0
    iget-object v1, v2, LD1/M;->l:Ljava/lang/Object;

    .line 30
    .line 31
    sget-object v3, LR1/a;->g:LR1/a;

    .line 32
    .line 33
    iget v4, v2, LD1/M;->n:I

    .line 34
    .line 35
    const/4 v5, 0x1

    .line 36
    const/4 v6, 0x0

    .line 37
    if-eqz v4, :cond_2

    .line 38
    .line 39
    if-ne v4, v5, :cond_1

    .line 40
    .line 41
    iget-object v3, v2, LD1/M;->k:LB/g;

    .line 42
    .line 43
    iget-object v2, v2, LD1/M;->j:LB/g;

    .line 44
    .line 45
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 50
    .line 51
    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 52
    .line 53
    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    throw v1

    .line 57
    :cond_2
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    new-array v1, v6, [LM1/e;

    .line 61
    .line 62
    iput-object v0, v2, LD1/M;->j:LB/g;

    .line 63
    .line 64
    iput-object v0, v2, LD1/M;->k:LB/g;

    .line 65
    .line 66
    iput v5, v2, LD1/M;->n:I

    .line 67
    .line 68
    const-string v4, "get_series"

    .line 69
    .line 70
    invoke-virtual {v0, v4, v1, v2}, LB/g;->i(Ljava/lang/String;[LM1/e;LS1/c;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    if-ne v1, v3, :cond_3

    .line 75
    .line 76
    return-object v3

    .line 77
    :cond_3
    move-object v2, v0

    .line 78
    move-object v3, v2

    .line 79
    :goto_1
    check-cast v1, Ljava/lang/String;

    .line 80
    .line 81
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 82
    .line 83
    .line 84
    invoke-static {v1}, LB/g;->w(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 85
    .line 86
    .line 87
    move-result-object v1

    .line 88
    new-instance v3, Ljava/util/ArrayList;

    .line 89
    .line 90
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    .line 91
    .line 92
    .line 93
    move-result v4

    .line 94
    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    .line 98
    .line 99
    .line 100
    move-result v4

    .line 101
    :goto_2
    if-ge v6, v4, :cond_8

    .line 102
    .line 103
    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 104
    .line 105
    .line 106
    move-result-object v5

    .line 107
    if-nez v5, :cond_4

    .line 108
    .line 109
    goto :goto_4

    .line 110
    :cond_4
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 111
    .line 112
    .line 113
    const-string v7, "series_id"

    .line 114
    .line 115
    const/4 v8, -0x1

    .line 116
    invoke-static {v5, v7, v8}, LB/g;->r(Lorg/json/JSONObject;Ljava/lang/String;I)I

    .line 117
    .line 118
    .line 119
    move-result v10

    .line 120
    if-gez v10, :cond_5

    .line 121
    .line 122
    const/4 v5, 0x0

    .line 123
    goto :goto_3

    .line 124
    :cond_5
    new-instance v7, LD1/q;

    .line 125
    .line 126
    const-string v8, "name"

    .line 127
    .line 128
    invoke-static {v5, v8}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object v8

    .line 132
    if-nez v8, :cond_6

    .line 133
    .line 134
    const-string v8, "Serie "

    .line 135
    .line 136
    invoke-static {v10, v8}, LE/h;->k(ILjava/lang/String;)Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v8

    .line 140
    :cond_6
    move-object v11, v8

    .line 141
    const-string v8, "cover"

    .line 142
    .line 143
    invoke-static {v5, v8}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v12

    .line 147
    const-string v8, "category_id"

    .line 148
    .line 149
    invoke-static {v5, v8}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v13

    .line 153
    invoke-static {v5}, LB/g;->m(Lorg/json/JSONObject;)D

    .line 154
    .line 155
    .line 156
    move-result-wide v14

    .line 157
    const-string v8, "last_modified"

    .line 158
    .line 159
    invoke-static {v5, v8}, LB/g;->u(Lorg/json/JSONObject;Ljava/lang/String;)J

    .line 160
    .line 161
    .line 162
    move-result-wide v16

    .line 163
    const-string v18, ""

    .line 164
    .line 165
    move-object v9, v7

    .line 166
    invoke-direct/range {v9 .. v18}, LD1/q;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;DJLjava/lang/String;)V

    .line 167
    .line 168
    .line 169
    move-object v5, v7

    .line 170
    :goto_3
    if-eqz v5, :cond_7

    .line 171
    .line 172
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 173
    .line 174
    .line 175
    :cond_7
    :goto_4
    add-int/lit8 v6, v6, 0x1

    .line 176
    .line 177
    goto :goto_2

    .line 178
    :cond_8
    return-object v3
.end method

.method public z(ILS1/c;)Ljava/lang/Object;
    .locals 19

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    const/4 v3, 0x0

    .line 7
    const/4 v4, 0x1

    .line 8
    instance-of v5, v1, LD1/N;

    .line 9
    .line 10
    if-eqz v5, :cond_0

    .line 11
    .line 12
    move-object v5, v1

    .line 13
    check-cast v5, LD1/N;

    .line 14
    .line 15
    iget v6, v5, LD1/N;->m:I

    .line 16
    .line 17
    const/high16 v7, -0x80000000

    .line 18
    .line 19
    and-int v8, v6, v7

    .line 20
    .line 21
    if-eqz v8, :cond_0

    .line 22
    .line 23
    sub-int/2addr v6, v7

    .line 24
    iput v6, v5, LD1/N;->m:I

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    new-instance v5, LD1/N;

    .line 28
    .line 29
    invoke-direct {v5, v0, v1}, LD1/N;-><init>(LB/g;LS1/c;)V

    .line 30
    .line 31
    .line 32
    :goto_0
    iget-object v1, v5, LD1/N;->k:Ljava/lang/Object;

    .line 33
    .line 34
    sget-object v6, LR1/a;->g:LR1/a;

    .line 35
    .line 36
    iget v7, v5, LD1/N;->m:I

    .line 37
    .line 38
    if-eqz v7, :cond_2

    .line 39
    .line 40
    if-ne v7, v4, :cond_1

    .line 41
    .line 42
    iget-object v5, v5, LD1/N;->j:LB/g;

    .line 43
    .line 44
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    goto :goto_1

    .line 48
    :cond_1
    new-instance v1, Ljava/lang/IllegalStateException;

    .line 49
    .line 50
    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 51
    .line 52
    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    throw v1

    .line 56
    :cond_2
    invoke-static {v1}, Ly2/l;->m0(Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v1

    .line 63
    new-instance v7, LM1/e;

    .line 64
    .line 65
    const-string v8, "series_id"

    .line 66
    .line 67
    invoke-direct {v7, v8, v1}, LM1/e;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 68
    .line 69
    .line 70
    new-array v1, v4, [LM1/e;

    .line 71
    .line 72
    aput-object v7, v1, v3

    .line 73
    .line 74
    iput-object v0, v5, LD1/N;->j:LB/g;

    .line 75
    .line 76
    iput v4, v5, LD1/N;->m:I

    .line 77
    .line 78
    const-string v7, "get_series_info"

    .line 79
    .line 80
    invoke-virtual {v0, v7, v1, v5}, LB/g;->i(Ljava/lang/String;[LM1/e;LS1/c;)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v1

    .line 84
    if-ne v1, v6, :cond_3

    .line 85
    .line 86
    return-object v6

    .line 87
    :cond_3
    move-object v5, v0

    .line 88
    :goto_1
    check-cast v1, Ljava/lang/String;

    .line 89
    .line 90
    invoke-static {v1}, Lh2/g;->X0(Ljava/lang/String;)Ljava/lang/CharSequence;

    .line 91
    .line 92
    .line 93
    move-result-object v1

    .line 94
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v1

    .line 98
    const-string v6, "{"

    .line 99
    .line 100
    invoke-static {v1, v6, v3}, Lh2/o;->A0(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 101
    .line 102
    .line 103
    move-result v6

    .line 104
    if-eqz v6, :cond_4

    .line 105
    .line 106
    new-instance v6, Lorg/json/JSONObject;

    .line 107
    .line 108
    invoke-direct {v6, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    goto :goto_2

    .line 112
    :cond_4
    new-instance v6, Lorg/json/JSONObject;

    .line 113
    .line 114
    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 115
    .line 116
    .line 117
    :goto_2
    const-string v1, "info"

    .line 118
    .line 119
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 120
    .line 121
    .line 122
    move-result-object v1

    .line 123
    if-nez v1, :cond_5

    .line 124
    .line 125
    new-instance v1, Lorg/json/JSONObject;

    .line 126
    .line 127
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 128
    .line 129
    .line 130
    :cond_5
    new-instance v15, Ljava/util/ArrayList;

    .line 131
    .line 132
    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 133
    .line 134
    .line 135
    const-string v7, "episodes"

    .line 136
    .line 137
    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object v6

    .line 141
    instance-of v7, v6, Lorg/json/JSONObject;

    .line 142
    .line 143
    if-eqz v7, :cond_9

    .line 144
    .line 145
    check-cast v6, Lorg/json/JSONObject;

    .line 146
    .line 147
    invoke-virtual {v6}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 148
    .line 149
    .line 150
    move-result-object v7

    .line 151
    const-string v8, "keys(...)"

    .line 152
    .line 153
    invoke-static {v7, v8}, LZ1/g;->d(Ljava/lang/Object;Ljava/lang/String;)V

    .line 154
    .line 155
    .line 156
    :cond_6
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 157
    .line 158
    .line 159
    move-result v8

    .line 160
    if-eqz v8, :cond_d

    .line 161
    .line 162
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    move-result-object v8

    .line 166
    check-cast v8, Ljava/lang/String;

    .line 167
    .line 168
    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 169
    .line 170
    .line 171
    move-result-object v9

    .line 172
    if-eqz v9, :cond_6

    .line 173
    .line 174
    invoke-static {v8}, LZ1/g;->b(Ljava/lang/Object;)V

    .line 175
    .line 176
    .line 177
    invoke-static {v8}, Lh2/n;->t0(Ljava/lang/String;)Ljava/lang/Integer;

    .line 178
    .line 179
    .line 180
    move-result-object v8

    .line 181
    if-eqz v8, :cond_7

    .line 182
    .line 183
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 184
    .line 185
    .line 186
    move-result v8

    .line 187
    goto :goto_3

    .line 188
    :cond_7
    const/4 v8, 0x0

    .line 189
    :goto_3
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 190
    .line 191
    .line 192
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    .line 193
    .line 194
    .line 195
    move-result v10

    .line 196
    const/4 v11, 0x0

    .line 197
    :goto_4
    if-ge v11, v10, :cond_6

    .line 198
    .line 199
    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 200
    .line 201
    .line 202
    move-result-object v12

    .line 203
    if-eqz v12, :cond_8

    .line 204
    .line 205
    invoke-static {v12, v8, v15}, LB/g;->d(Lorg/json/JSONObject;ILjava/util/ArrayList;)V

    .line 206
    .line 207
    .line 208
    :cond_8
    add-int/2addr v11, v4

    .line 209
    goto :goto_4

    .line 210
    :cond_9
    instance-of v7, v6, Lorg/json/JSONArray;

    .line 211
    .line 212
    if-eqz v7, :cond_d

    .line 213
    .line 214
    check-cast v6, Lorg/json/JSONArray;

    .line 215
    .line 216
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    .line 217
    .line 218
    .line 219
    move-result v7

    .line 220
    const/4 v8, 0x0

    .line 221
    :goto_5
    if-ge v8, v7, :cond_d

    .line 222
    .line 223
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    .line 224
    .line 225
    .line 226
    move-result-object v9

    .line 227
    if-eqz v9, :cond_b

    .line 228
    .line 229
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 230
    .line 231
    .line 232
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    .line 233
    .line 234
    .line 235
    move-result v10

    .line 236
    const/4 v11, 0x0

    .line 237
    :goto_6
    if-ge v11, v10, :cond_c

    .line 238
    .line 239
    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 240
    .line 241
    .line 242
    move-result-object v12

    .line 243
    if-eqz v12, :cond_a

    .line 244
    .line 245
    invoke-static {v12, v3, v15}, LB/g;->d(Lorg/json/JSONObject;ILjava/util/ArrayList;)V

    .line 246
    .line 247
    .line 248
    :cond_a
    add-int/2addr v11, v4

    .line 249
    goto :goto_6

    .line 250
    :cond_b
    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 251
    .line 252
    .line 253
    move-result-object v9

    .line 254
    if-eqz v9, :cond_c

    .line 255
    .line 256
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 257
    .line 258
    .line 259
    invoke-static {v9, v3, v15}, LB/g;->d(Lorg/json/JSONObject;ILjava/util/ArrayList;)V

    .line 260
    .line 261
    .line 262
    :cond_c
    add-int/2addr v8, v4

    .line 263
    goto :goto_5

    .line 264
    :cond_d
    new-instance v6, LD1/b;

    .line 265
    .line 266
    invoke-direct {v6, v4}, LD1/b;-><init>(I)V

    .line 267
    .line 268
    .line 269
    new-instance v7, LD1/b;

    .line 270
    .line 271
    invoke-direct {v7, v2}, LD1/b;-><init>(I)V

    .line 272
    .line 273
    .line 274
    new-array v2, v2, [LY1/l;

    .line 275
    .line 276
    aput-object v6, v2, v3

    .line 277
    .line 278
    aput-object v7, v2, v4

    .line 279
    .line 280
    new-instance v4, LP1/a;

    .line 281
    .line 282
    invoke-direct {v4, v3, v2}, LP1/a;-><init>(ILjava/lang/Object;)V

    .line 283
    .line 284
    .line 285
    invoke-static {v15, v4}, LN1/n;->v0(Ljava/util/List;Ljava/util/Comparator;)V

    .line 286
    .line 287
    .line 288
    new-instance v2, LD1/G;

    .line 289
    .line 290
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 291
    .line 292
    .line 293
    const-string v3, "name"

    .line 294
    .line 295
    invoke-static {v1, v3}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 296
    .line 297
    .line 298
    move-result-object v3

    .line 299
    if-nez v3, :cond_e

    .line 300
    .line 301
    const-string v3, ""

    .line 302
    .line 303
    :cond_e
    move-object v8, v3

    .line 304
    const-string v3, "cover"

    .line 305
    .line 306
    invoke-static {v1, v3}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 307
    .line 308
    .line 309
    move-result-object v9

    .line 310
    invoke-static {v1}, LB/g;->o(Lorg/json/JSONObject;)Ljava/lang/String;

    .line 311
    .line 312
    .line 313
    move-result-object v10

    .line 314
    const-string v3, "plot"

    .line 315
    .line 316
    invoke-static {v1, v3}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 317
    .line 318
    .line 319
    move-result-object v11

    .line 320
    const-string v3, "cast"

    .line 321
    .line 322
    invoke-static {v1, v3}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 323
    .line 324
    .line 325
    move-result-object v12

    .line 326
    const-string v3, "director"

    .line 327
    .line 328
    invoke-static {v1, v3}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 329
    .line 330
    .line 331
    move-result-object v13

    .line 332
    const-string v3, "genre"

    .line 333
    .line 334
    invoke-static {v1, v3}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 335
    .line 336
    .line 337
    move-result-object v14

    .line 338
    const-string v3, "releaseDate"

    .line 339
    .line 340
    invoke-static {v1, v3}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 341
    .line 342
    .line 343
    move-result-object v3

    .line 344
    if-nez v3, :cond_f

    .line 345
    .line 346
    const-string v3, "release_date"

    .line 347
    .line 348
    invoke-static {v1, v3}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 349
    .line 350
    .line 351
    move-result-object v3

    .line 352
    if-nez v3, :cond_f

    .line 353
    .line 354
    const-string v3, "year"

    .line 355
    .line 356
    invoke-static {v1, v3}, LB/g;->B(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    .line 357
    .line 358
    .line 359
    move-result-object v3

    .line 360
    :cond_f
    if-eqz v3, :cond_10

    .line 361
    .line 362
    const/4 v4, 0x4

    .line 363
    invoke-static {v4, v3}, Lh2/g;->W0(ILjava/lang/String;)Ljava/lang/String;

    .line 364
    .line 365
    .line 366
    move-result-object v3

    .line 367
    goto :goto_7

    .line 368
    :cond_10
    const/4 v3, 0x0

    .line 369
    :goto_7
    invoke-static {v1}, LB/g;->m(Lorg/json/JSONObject;)D

    .line 370
    .line 371
    .line 372
    move-result-wide v16

    .line 373
    move-object v7, v2

    .line 374
    move-object v1, v15

    .line 375
    move-object v15, v3

    .line 376
    move-object/from16 v18, v1

    .line 377
    .line 378
    invoke-direct/range {v7 .. v18}, LD1/G;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DLjava/util/ArrayList;)V

    .line 379
    .line 380
    .line 381
    return-object v2
.end method
