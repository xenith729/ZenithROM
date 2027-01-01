.class public abstract Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyHelper;
.super Ljava/lang/Object;


# direct methods
.method public static call(Landroid/content/ContentProviderClient;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 2

    # The registered provider only knows the app chosen for the side button
    const-string v0, "key"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "key_app"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0, p1, p2, p3}, Landroid/content/ContentProviderClient;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeySettingsProvider;

    invoke-direct {v0}, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeySettingsProvider;-><init>()V

    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/content/ContentProvider;->attachInfo(Landroid/content/Context;Landroid/content/pm/ProviderInfo;)V

    invoke-virtual {v0, p1, p2, p3}, Landroid/content/ContentProvider;->call(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public static getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    .locals 0

    # The double press is off by default, unlike the side button one
    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public static getItems(Landroid/content/Context;ILjava/lang/String;)Ljava/util/List;
    .locals 4

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    invoke-static {p0, p1, p2}, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyUtils;->getFunctionKeyItems(Landroid/content/Context;ILjava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string v1, "bixby"

    const-string v2, "Bixby"

    const v3, 0x30d40

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyHelper;->addShortPressItem(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "gemini"

    const-string v2, "Google Gemini"

    const v3, 0x30da4

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyHelper;->addShortPressItem(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "camera"

    const-string v2, "Camera"

    const v3, 0x30e08

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyHelper;->addShortPressItem(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "flashlight"

    const-string v2, "Flashlight"

    const v3, 0x30e6c

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyHelper;->addShortPressItem(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "recents"

    const-string v2, "Recent apps"

    const v3, 0x30ed0

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyHelper;->addShortPressItem(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "home"

    const-string v2, "Home screen"

    const v3, 0x30f34

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyHelper;->addShortPressItem(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "quickpanel"

    const-string v2, "Quick panel"

    const v3, 0x30f98

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyHelper;->addShortPressItem(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "screenshot"

    const-string v2, "Screenshot"

    const v3, 0x30ffc

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyHelper;->addShortPressItem(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "playpause"

    const-string v2, "Play / Pause media"

    const v3, 0x31060

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyHelper;->addShortPressItem(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v1, "silent"

    const-string v2, "Silent mode toggle"

    const v3, 0x310c4

    invoke-static {v0, v1, v2, v3}, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyHelper;->addShortPressItem(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;I)V

    return-object v0
.end method

.method private static addShortPressItem(Ljava/util/ArrayList;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 8

    new-instance v0, Lcom/samsung/android/settings/usefulfeature/functionkey/item/FunctionKeyAction;

    const-string v1, "bixby_key_short_"

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, p2

    const/4 v6, 0x0

    move v7, p3

    invoke-direct/range {v0 .. v7}, Lcom/samsung/android/settings/usefulfeature/functionkey/item/FunctionKeyItem;-><init>(Ljava/lang/String;IILandroid/graphics/drawable/Drawable;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public static setDefault(Landroid/content/Context;I)V
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "bixby_key_config_doublepress_selected_item"

    sget-object v1, Lcom/samsung/android/settings/usefulfeature/UsefulfeatureUtils;->FUNC_KEY_DOUBLE_SELECTED_ITEM_DEFAULT:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    const-string v0, "bixby_key_config_doublepress_selected_actions"

    sget-object v1, Lcom/samsung/android/settings/usefulfeature/UsefulfeatureUtils;->FUNC_KEY_DOUBLE_SELECTED_ACTIONS_DEFAULT:Ljava/lang/String;

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    return-void
.end method

.method public static syncKeyInfo(Landroid/content/Context;IZ)V
    .locals 5

    # Tell BixbyKeyHandler (services.jar) what the selected item does
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v1, "bixby_key_config_doublepress_selected_item"

    invoke-static {v0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {p0, p1, v2}, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyHelper;->getItems(Landroid/content/Context;ILjava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/samsung/android/settings/usefulfeature/functionkey/item/FunctionKeyItem;

    iget-object v4, v3, Lcom/samsung/android/settings/usefulfeature/functionkey/item/FunctionKeyItem;->key:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :goto_0

    instance-of v4, v3, Lcom/samsung/android/settings/usefulfeature/functionkey/item/FunctionKeyApplication;

    if-eqz v4, :cond_0

    check-cast v3, Lcom/samsung/android/settings/usefulfeature/functionkey/item/FunctionKeyApplication;

    invoke-static {p0, v3}, Lcom/samsung/android/settings/usefulfeature/functionkey/BixbyKeyUtils;->getFunctionKeyAction(Landroid/content/Context;Lcom/samsung/android/settings/usefulfeature/functionkey/item/FunctionKeyApplication;)Lcom/samsung/android/settings/usefulfeature/functionkey/item/FunctionKeyAction;

    move-result-object v3

    if-eqz v3, :cond_1

    :cond_0
    check-cast v3, Lcom/samsung/android/settings/usefulfeature/functionkey/item/FunctionKeyAction;

    const-string v1, "bixby_key_config_doublepress_type"

    iget v2, v3, Lcom/samsung/android/settings/usefulfeature/functionkey/item/FunctionKeyAction;->actionType:I

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    const-string v1, "bixby_key_config_doublepress_value"

    iget-object v2, v3, Lcom/samsung/android/settings/usefulfeature/functionkey/item/FunctionKeyAction;->actionValue:Ljava/lang/String;

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    :cond_1
    return-void
.end method
