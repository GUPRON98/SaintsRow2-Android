.class public Ld;
.super Ljava/util/TimerTask;


# static fields
.field public static a:I

.field public static b:I

.field public static c:I

.field public static d:Z

.field public static e:Z

.field private static f:Ljava/util/Timer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput v0, Ld;->a:I

    sput v0, Ld;->b:I

    sput v0, Ld;->c:I

    sput-boolean v0, Ld;->d:Z

    sput-boolean v0, Ld;->e:Z

    const/4 v0, 0x0

    sput-object v0, Ld;->f:Ljava/util/Timer;

    return-void
.end method

.method protected constructor <init>(I)V
    .locals 1

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    mul-int/lit8 v0, p1, 0x3c

    sput v0, Ld;->a:I

    sput p1, Ld;->b:I

    const/4 p1, 0x0

    sput p1, Ld;->c:I

    return-void
.end method

.method public static a()V
    .locals 8

    sget-object v0, Ld;->f:Ljava/util/Timer;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    sput-object v0, Ld;->f:Ljava/util/Timer;

    sget-object v2, Ld;->f:Ljava/util/Timer;

    new-instance v3, Ld;

    const/4 v0, 0x3

    invoke-direct {v3, v0}, Ld;-><init>(I)V

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x3e8

    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    sput-boolean v1, Ld;->e:Z

    :cond_0
    sput-boolean v1, Ld;->d:Z

    return-void
.end method

.method public static b()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Ld;->d:Z

    sput-boolean v0, Ld;->e:Z

    sget-object v0, Ld;->f:Ljava/util/Timer;

    if-eqz v0, :cond_0

    sget-object v0, Ld;->f:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    const/4 v0, 0x0

    sput-object v0, Ld;->f:Ljava/util/Timer;

    :cond_0
    return-void
.end method

.method public static c()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Ld;->d:Z

    return-void
.end method

.method public static d()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    sget v1, Ld;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    sget v1, Ld;->c:I

    const/16 v2, 0xa

    if-ge v1, v2, :cond_0

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    goto :goto_0

    :cond_0
    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    :goto_0
    sget v1, Ld;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 2

    sget-boolean v0, Ld;->d:Z

    if-eqz v0, :cond_2

    sget v0, Ld;->a:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Ld;->a:I

    sget v0, Ld;->a:I

    const/4 v1, 0x0

    if-lez v0, :cond_1

    sget v0, Ld;->c:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Ld;->c:I

    sget v0, Ld;->c:I

    if-gez v0, :cond_2

    sget v0, Ld;->b:I

    if-lez v0, :cond_0

    const/16 v0, 0x3b

    sput v0, Ld;->c:I

    sget v0, Ld;->b:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Ld;->b:I

    goto :goto_0

    :cond_0
    sput v1, Ld;->c:I

    sput v1, Ld;->b:I

    goto :goto_0

    :cond_1
    sput v1, Ld;->c:I

    sput v1, Ld;->b:I

    invoke-static {}, Le;->jC()V

    :cond_2
    :goto_0
    return-void
.end method
