.class public final LSaintsRow2;
.super Ljavax/microedition/midlet/MIDlet;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field static a:Le;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljavax/microedition/midlet/MIDlet;-><init>()V

    new-instance v0, Le;

    invoke-direct {v0, p0}, Le;-><init>(Ljavax/microedition/midlet/MIDlet;)V

    sput-object v0, LSaintsRow2;->a:Le;

    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method protected destroyApp(Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/midlet/MIDletStateChangeException;
        }
    .end annotation

    sget-object p1, LSaintsRow2;->a:Le;

    if-eqz p1, :cond_0

    invoke-static {}, Le;->jt()V

    :cond_0
    return-void
.end method

.method protected pauseApp()V
    .locals 1

    sget-object v0, LSaintsRow2;->a:Le;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-static {v0}, Le;->aJ(Z)V

    :cond_0
    return-void
.end method

.method public run()V
    .locals 1

    :try_start_0
    invoke-static {}, Le;->jo()V

    invoke-static {}, Le;->jA()V

    sget-object v0, LSaintsRow2;->a:Le;

    invoke-virtual {v0}, Le;->js()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    return-void
.end method

.method protected startApp()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/midlet/MIDletStateChangeException;
        }
    .end annotation

    sget-object v0, LSaintsRow2;->a:Le;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    invoke-static {v0}, Le;->aJ(Z)V

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :goto_0
    return-void
.end method
