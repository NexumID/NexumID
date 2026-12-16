.class public final Lcom/djchany/iptv/NetFix;
.super Ljava/lang/Object;
.source "NetFix.java"

# Corrige "https://host:PUERTO" -> "http://host:PUERTO" cuando el puerto no es 443/8443.
# (Servidores Xtream en puertos como 8080/2095/25461 hablan HTTP plano; con https
#  fallan con "Unable to parse TLS packet header".)
.method public static fix(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-nez p0, :ok
    return-object p0

    :ok
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v1
    const-string v2, "https://"
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :ret

    const/16 v2, 0x8
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1

    const/16 v2, 0x2f
    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(I)I
    move-result v2
    if-gez v2, :cut
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v2

    :cut
    const/4 v3, 0x0
    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v3

    const/16 v4, 0x3a
    invoke-virtual {v3, v4}, Ljava/lang/String;->lastIndexOf(I)I
    move-result v4
    if-ltz v4, :ret

    add-int/lit8 v4, v4, 0x1
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3

    const-string v4, "443"
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :ret

    const-string v4, "8443"
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-nez v4, :ret

    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "http://"
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0

    :ret
    return-object v0
.end method
