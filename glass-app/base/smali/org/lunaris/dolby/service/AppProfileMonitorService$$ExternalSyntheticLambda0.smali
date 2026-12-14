.class public final synthetic Lorg/lunaris/dolby/service/AppProfileMonitorService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/lunaris/dolby/service/AppProfileMonitorService;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Lorg/lunaris/dolby/service/AppProfileMonitorService;ZLjava/lang/String;Landroid/content/SharedPreferences;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService$$ExternalSyntheticLambda0;->f$0:Lorg/lunaris/dolby/service/AppProfileMonitorService;

    iput-boolean p2, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService$$ExternalSyntheticLambda0;->f$1:Z

    iput-object p3, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService$$ExternalSyntheticLambda0;->f$3:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService$$ExternalSyntheticLambda0;->f$0:Lorg/lunaris/dolby/service/AppProfileMonitorService;

    iget-boolean v1, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService$$ExternalSyntheticLambda0;->f$1:Z

    iget-object v2, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object p0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService$$ExternalSyntheticLambda0;->f$3:Landroid/content/SharedPreferences;

    invoke-static {v0, v1, v2, p0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->$r8$lambda$pSDEtz653cwv--d-FgBnF4frUJw(Lorg/lunaris/dolby/service/AppProfileMonitorService;ZLjava/lang/String;Landroid/content/SharedPreferences;)V

    return-void
.end method
