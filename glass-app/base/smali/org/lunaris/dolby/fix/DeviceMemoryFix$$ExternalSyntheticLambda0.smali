.class public final synthetic Lorg/lunaris/dolby/fix/DeviceMemoryFix$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntFunction;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/data/DolbyRepository;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/data/DolbyRepository;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/fix/DeviceMemoryFix$$ExternalSyntheticLambda0;->f$0:Lorg/lunaris/dolby/data/DolbyRepository;

    return-void
.end method


# virtual methods
.method public final apply(I)Ljava/lang/Object;
    .registers 2

    .line 0
    iget-object p0, p0, Lorg/lunaris/dolby/fix/DeviceMemoryFix$$ExternalSyntheticLambda0;->f$0:Lorg/lunaris/dolby/data/DolbyRepository;

    invoke-virtual {p0, p1}, Lorg/lunaris/dolby/data/DolbyRepository;->getProfilePrefs$app(I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
