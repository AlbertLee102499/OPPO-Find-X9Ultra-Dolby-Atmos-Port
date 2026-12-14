.class public final Lorg/lunaris/dolby/service/AppProfileMonitorService$checkForegroundAppRunnable$1;
.super Ljava/lang/Object;
.source "AppProfileMonitorService.kt"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lorg/lunaris/dolby/service/AppProfileMonitorService;-><init>()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0011\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016\u00a8\u0006\u0004"
    }
    d2 = {
        "org/lunaris/dolby/service/AppProfileMonitorService$checkForegroundAppRunnable$1",
        "Ljava/lang/Runnable;",
        "run",
        "",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x3,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lorg/lunaris/dolby/service/AppProfileMonitorService;


# direct methods
.method constructor <init>(Lorg/lunaris/dolby/service/AppProfileMonitorService;)V
    .registers 2

    iput-object p1, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService$checkForegroundAppRunnable$1;->this$0:Lorg/lunaris/dolby/service/AppProfileMonitorService;

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 42
    iget-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService$checkForegroundAppRunnable$1;->this$0:Lorg/lunaris/dolby/service/AppProfileMonitorService;

    # invokes: Lorg/lunaris/dolby/service/AppProfileMonitorService;->checkForegroundApp()V
    invoke-static {v0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->access$checkForegroundApp(Lorg/lunaris/dolby/service/AppProfileMonitorService;)V

    .line 43
    iget-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService$checkForegroundAppRunnable$1;->this$0:Lorg/lunaris/dolby/service/AppProfileMonitorService;

    # getter for: Lorg/lunaris/dolby/service/AppProfileMonitorService;->isMonitoring:Z
    invoke-static {v0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->access$isMonitoring$p(Lorg/lunaris/dolby/service/AppProfileMonitorService;)Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 44
    iget-object v0, p0, Lorg/lunaris/dolby/service/AppProfileMonitorService$checkForegroundAppRunnable$1;->this$0:Lorg/lunaris/dolby/service/AppProfileMonitorService;

    # getter for: Lorg/lunaris/dolby/service/AppProfileMonitorService;->handler:Landroid/os/Handler;
    invoke-static {v0}, Lorg/lunaris/dolby/service/AppProfileMonitorService;->access$getHandler$p(Lorg/lunaris/dolby/service/AppProfileMonitorService;)Landroid/os/Handler;

    move-result-object v0

    check-cast p0, Ljava/lang/Runnable;

    const-wide/16 v1, 0x7d0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1a
    return-void
.end method
