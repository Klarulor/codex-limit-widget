.class final Lee/klarulor/allowance/Language;
.super Ljava/lang/Object;
.source "Language.java"


# static fields
.field static final CODES:[Ljava/lang/String;

.field static final NAMES:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 7
    const-string v0, "et"

    const-string v1, "fi"

    const-string v2, "en"

    const-string v3, "ru"

    const-string v4, "uk"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lee/klarulor/allowance/Language;->CODES:[Ljava/lang/String;

    .line 8
    const-string v0, "Eesti"

    const-string v1, "Suomi"

    const-string v2, "English"

    const-string v3, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"

    const-string v4, "\u0423\u043a\u0440\u0430\u0457\u043d\u0441\u044c\u043a\u0430"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lee/klarulor/allowance/Language;->NAMES:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static current(Landroid/content/Context;)I
    .locals 4

    .line 10
    invoke-static {p0}, Lee/klarulor/allowance/Data;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "locale"

    const-string v1, "en"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 11
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v2, Lee/klarulor/allowance/Language;->CODES:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 12
    :cond_1
    return v0
.end method

.method static wrap(Landroid/content/Context;)Landroid/content/Context;
    .locals 3

    .line 15
    sget-object v0, Lee/klarulor/allowance/Language;->CODES:[Ljava/lang/String;

    invoke-static {p0}, Lee/klarulor/allowance/Language;->current(Landroid/content/Context;)I

    move-result v1

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    move-result-object v0

    .line 16
    new-instance v1, Landroid/content/res/Configuration;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 17
    invoke-virtual {v1, v0}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    .line 18
    invoke-virtual {p0, v1}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p0

    return-object p0
.end method
