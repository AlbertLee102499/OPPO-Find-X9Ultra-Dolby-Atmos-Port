.class public final synthetic Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda1;->f$0:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 1

    .line 0
    iget p0, p0, Lorg/lunaris/dolby/info/HrirRow$$ExternalSyntheticLambda1;->f$0:I

    invoke-static {p0}, Lorg/lunaris/dolby/info/HrirRow;->lambda$select$4(I)V

    return-void
.end method
