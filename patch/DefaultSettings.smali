.class public final Lcom/DefaultSettings;
.super Ljava/lang/Object;
.source "DefaultSettings.java"


# direct methods
# Writes the build's default settings, only for keys that have no stored value yet.
.method public static apply(Landroid/content/Context;)V
    .locals 4

    :try_start_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    # Photo aspect ratio: 0 = 16:9
    const-string v1, "key_aspect_ratio"

    const-string v2, "0"

    invoke-static {v0, v1, v2}, Lcom/DefaultSettings;->putIfAbsent(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    # Lens blacklist: hide camera 0, which duplicates camera 2 (main 1.0x lens)
    const-string v1, "lens_bl_key"

    const-string v2, "0"

    invoke-static {v0, v1, v2}, Lcom/DefaultSettings;->putIfAbsent(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    # Color Transform for camera 2 (main 1.0x lens): 1 = Fix Standart
    const-string v1, "c_t_key_2"

    const-string v2, "1"

    invoke-static {v0, v1, v2}, Lcom/DefaultSettings;->putIfAbsent(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    return-void
.end method

.method private static putIfAbsent(Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method
