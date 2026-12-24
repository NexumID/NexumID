.class public final Ln/T;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic g:Landroid/widget/TextView;

.field public final synthetic h:Landroid/graphics/Typeface;

.field public final synthetic i:I


# direct methods
.method public constructor <init>(Landroid/widget/TextView;Landroid/graphics/Typeface;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ln/T;->g:Landroid/widget/TextView;

    .line 5
    .line 6
    iput-object p2, p0, Ln/T;->h:Landroid/graphics/Typeface;

    .line 7
    .line 8
    iput p3, p0, Ln/T;->i:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 1
    iget-object v0, p0, Ln/T;->h:Landroid/graphics/Typeface;

    .line 2
    .line 3
    iget v1, p0, Ln/T;->i:I

    .line 4
    .line 5
    iget-object v2, p0, Ln/T;->g:Landroid/widget/TextView;

    .line 6
    .line 7
    invoke-virtual {v2, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
