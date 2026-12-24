.class public final synthetic LE1/g0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic g:LY1/l;

.field public final synthetic h:Landroid/widget/EditText;

.field public final synthetic i:Lcom/djchany/iptv/ui/SettingsActivity;


# direct methods
.method public synthetic constructor <init>(LY1/l;Landroid/widget/EditText;Lcom/djchany/iptv/ui/SettingsActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LE1/g0;->g:LY1/l;

    iput-object p2, p0, LE1/g0;->h:Landroid/widget/EditText;

    iput-object p3, p0, LE1/g0;->i:Lcom/djchany/iptv/ui/SettingsActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1
    sget p1, Lcom/djchany/iptv/ui/SettingsActivity;->F:I

    .line 2
    .line 3
    iget-object p1, p0, LE1/g0;->h:Landroid/widget/EditText;

    .line 4
    .line 5
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    iget-object p2, p0, LE1/g0;->g:LY1/l;

    .line 14
    .line 15
    invoke-interface {p2, p1}, LY1/l;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    iget-object p1, p0, LE1/g0;->i:Lcom/djchany/iptv/ui/SettingsActivity;

    .line 19
    .line 20
    invoke-virtual {p1}, Lcom/djchany/iptv/ui/SettingsActivity;->q()V

    .line 21
    .line 22
    .line 23
    return-void
.end method
