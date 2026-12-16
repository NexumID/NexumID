.class public final synthetic Ln0/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ln0/B;


# instance fields
.field public final synthetic a:Ln0/k;

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ln0/k;Ljava/lang/Object;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln0/h;->a:Ln0/k;

    iput-object p2, p0, Ln0/h;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Ln0/a;LV/T;)V
    .locals 2

    .line 1
    iget-object v0, p0, Ln0/h;->a:Ln0/k;

    .line 2
    .line 3
    iget-object v1, p0, Ln0/h;->b:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-virtual {v0, v1, p1, p2}, Ln0/k;->v(Ljava/lang/Object;Ln0/a;LV/T;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
