.class final Lc;
.super Ljava/lang/Object;


# static fields
.field static G:Lc;

.field static H:I

.field static I:Z

.field static J:Lc;

.field static K:Z

.field static L:I

.field static M:Z

.field static N:I

.field static O:I

.field static Z:[I

.field static a:[I

.field static aa:I

.field static ab:Z

.field static ac:I

.field static ad:I

.field static ae:I

.field static af:Z

.field static ag:I

.field static ah:I

.field static ai:Z

.field static aj:Z

.field static b:[I


# instance fields
.field A:I

.field B:I

.field C:I

.field D:Lc;

.field E:I

.field F:Ljava/lang/Object;

.field P:I

.field Q:Z

.field R:I

.field S:Z

.field T:I

.field U:[[I

.field V:I

.field W:I

.field X:I

.field Y:I

.field c:I

.field d:I

.field e:I

.field f:I

.field g:[I

.field h:I

.field i:I

.field j:I

.field k:I

.field l:[I

.field m:[I

.field n:[I

.field o:I

.field p:I

.field q:I

.field r:[[I

.field s:I

.field t:Lc;

.field u:I

.field v:I

.field w:I

.field x:I

.field y:I

.field z:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x4

    new-array v1, v0, [I

    sput-object v1, Lc;->a:[I

    new-array v0, v0, [I

    sput-object v0, Lc;->b:[I

    const/4 v0, 0x0

    sput v0, Lc;->N:I

    sput v0, Lc;->ah:I

    sput-boolean v0, Lc;->ai:Z

    const/4 v0, 0x1

    sput-boolean v0, Lc;->aj:Z

    return-void
.end method

.method constructor <init>(I)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    new-array v1, v0, [I

    iput-object v1, p0, Lc;->l:[I

    new-array v1, v0, [I

    iput-object v1, p0, Lc;->m:[I

    new-array v0, v0, [I

    iput-object v0, p0, Lc;->n:[I

    iput p1, p0, Lc;->d:I

    return-void
.end method

.method static a(III)V
    .locals 2

    const/16 v0, 0xd

    invoke-static {v0}, Le;->oH(I)Lc;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p0, "Can\'t find instance for pickup"

    invoke-static {p0}, Le;->a(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lc;->b(Z)V

    iput p0, v0, Lc;->B:I

    const/4 p0, 0x0

    iput p0, v0, Lc;->y:I

    invoke-virtual {v0, p1, p2}, Lc;->c(II)V

    const p0, -0x7fffffff

    iput p0, v0, Lc;->j:I

    return-void
.end method

.method static c()V
    .locals 0

    invoke-static {}, Lc;->m()V

    return-void
.end method

.method static e(Z)V
    .locals 0

    xor-int/lit8 p0, p0, 0x1

    sput-boolean p0, Lc;->M:Z

    return-void
.end method

.method static m()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lc;->G:Lc;

    const/4 v0, 0x0

    sput v0, Lc;->H:I

    return-void
.end method


# virtual methods
.method A()V
    .locals 1

    iget v0, p0, Lc;->w:I

    or-int/lit16 v0, v0, 0x80

    iput v0, p0, Lc;->w:I

    return-void
.end method

.method A(I)V
    .locals 6

    iget-object p1, p0, Lc;->U:[[I

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget p1, p0, Lc;->X:I

    iget-object v0, p0, Lc;->l:[I

    iget-object v1, p0, Lc;->m:[I

    invoke-static {v0, v1}, Le;->a([I[I)I

    move-result v0

    add-int/2addr p1, v0

    iput p1, p0, Lc;->X:I

    iget p1, p0, Lc;->X:I

    const/high16 v0, 0x1e0000

    if-ge p1, v0, :cond_1

    return-void

    :cond_1
    iget p1, p0, Lc;->X:I

    div-int/2addr p1, v0

    iget v1, p0, Lc;->X:I

    rem-int/2addr v1, v0

    iput v1, p0, Lc;->X:I

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_3

    iget v2, p0, Lc;->V:I

    iget v3, p0, Lc;->W:I

    add-int/2addr v2, v3

    const/16 v3, 0x1e

    rem-int/2addr v2, v3

    iget-object v4, p0, Lc;->l:[I

    iget-object v5, p0, Lc;->U:[[I

    aget-object v2, v5, v2

    const/4 v5, 0x3

    invoke-static {v4, v0, v2, v0, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v2, p0, Lc;->W:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lc;->V:I

    add-int/lit8 v2, v2, 0x1

    rem-int/2addr v2, v3

    iput v2, p0, Lc;->V:I

    goto :goto_1

    :cond_2
    iget v2, p0, Lc;->W:I

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, p0, Lc;->W:I

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method

.method B()V
    .locals 4

    const/4 v0, 0x4

    invoke-static {v0}, Le;->b(I)I

    move-result v1

    const v2, 0x19220

    mul-int v1, v1, v2

    iget-object v2, p0, Lc;->n:[I

    iget-object v3, p0, Lc;->g:[I

    aget v0, v3, v0

    invoke-static {v1}, Le;->g(I)I

    move-result v3

    invoke-static {v0, v3}, Le;->c(II)I

    move-result v0

    const/4 v3, 0x0

    aput v0, v2, v3

    iget-object v0, p0, Lc;->n:[I

    iget-object v2, p0, Lc;->g:[I

    const/4 v3, 0x5

    aget v2, v2, v3

    invoke-static {v1}, Le;->f(I)I

    move-result v3

    invoke-static {v2, v3}, Le;->c(II)I

    move-result v2

    const/4 v3, 0x1

    aput v2, v0, v3

    iget-object v0, p0, Lc;->n:[I

    const/4 v2, 0x3

    aput v1, v0, v2

    return-void
.end method

.method B(I)V
    .locals 3

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lc;->e(I)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lc;->f(I)V

    iput p1, p0, Lc;->A:I

    sget-object p1, Le;->fe:[[I

    iget-object v1, p0, Lc;->g:[I

    const/4 v2, 0x6

    aget v1, v1, v2

    aget-object p1, p1, v1

    sput-object p1, Lc;->Z:[I

    sput v0, Lc;->aa:I

    return-void
.end method

.method C()V
    .locals 1

    invoke-virtual {p0}, Lc;->A()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lc;->b(Z)V

    return-void
.end method

.method C(I)V
    .locals 6

    invoke-virtual {p0, p1}, Lc;->D(I)V

    iget v0, p0, Lc;->x:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    iget v0, p0, Lc;->o:I

    if-eqz v0, :cond_6

    sget-boolean v0, Le;->fg:Z

    if-nez v0, :cond_2

    sget-boolean v0, Le;->h:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lc;->R()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, p1}, Lc;->G(I)I

    move-result v0

    :goto_0
    if-eqz v0, :cond_2

    iget v3, p0, Lc;->o:I

    if-gez v3, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    iget v3, p0, Lc;->o:I

    const/16 v4, 0x28f

    invoke-static {v3, v4}, Le;->c(II)I

    move-result v3

    :goto_1
    const/high16 v4, 0x20000

    add-int/2addr v3, v4

    mul-int v0, v0, v3

    mul-int v0, v0, p1

    shr-int/lit8 v0, v0, 0xa

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    sget-boolean v3, Le;->h:Z

    if-nez v3, :cond_3

    sget-boolean v3, Lc;->ab:Z

    if-eqz v3, :cond_3

    sget v3, Lc;->ac:I

    sub-int/2addr v3, p1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    sput v3, Lc;->ac:I

    sget v3, Lc;->ad:I

    if-gtz v3, :cond_3

    sput-boolean v2, Lc;->ab:Z

    invoke-virtual {p0}, Lc;->P()Z

    invoke-virtual {p0}, Lc;->P()Z

    :cond_3
    if-nez v0, :cond_5

    iget-object v0, p0, Lc;->l:[I

    aget v0, v0, v1

    const v3, 0xc910

    add-int/2addr v0, v3

    const v3, 0x19220

    div-int/2addr v0, v3

    mul-int v0, v0, v3

    iget-object v3, p0, Lc;->l:[I

    aget v3, v3, v1

    invoke-static {v0, v3}, Le;->g(II)I

    move-result v0

    invoke-static {v0}, Le;->c(I)I

    move-result v3

    const/high16 v4, 0x10000

    mul-int v4, v4, p1

    mul-int v3, v3, v4

    shr-int/lit8 v3, v3, 0xa

    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v4

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-le v4, v5, :cond_4

    goto :goto_3

    :cond_4
    move v0, v3

    :cond_5
    :goto_3
    if-eqz v0, :cond_6

    iget-object v3, p0, Lc;->l:[I

    iget-object v4, p0, Lc;->l:[I

    aget v4, v4, v1

    add-int/2addr v4, v0

    const v0, 0x64880

    invoke-static {v4, v0}, Le;->b(II)I

    move-result v0

    aput v0, v3, v1

    goto :goto_4

    :pswitch_1
    iput v2, p0, Lc;->p:I

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lc;->f(I)V

    :cond_6
    :goto_4
    invoke-virtual {p0, p1}, Lc;->E(I)V

    sget-object p1, Le;->dX:Lc;

    iget-object v0, p0, Lc;->l:[I

    aget v0, v0, v2

    iget-object v2, p0, Lc;->l:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    invoke-virtual {p1, v0, v2}, Lc;->c(II)V

    sget-object p1, Le;->dX:Lc;

    iget-object p1, p1, Lc;->l:[I

    iget-object v0, p0, Lc;->l:[I

    aget v0, v0, v1

    aput v0, p1, v1

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method D()V
    .locals 2

    iget v0, p0, Lc;->w:I

    or-int/lit16 v0, v0, 0x80

    iput v0, p0, Lc;->w:I

    iget v0, p0, Lc;->h:I

    iget v1, p0, Lc;->i:I

    invoke-static {v0, v1}, Le;->k(II)I

    move-result v0

    invoke-virtual {p0, v0}, Lc;->p(I)V

    const/16 v0, 0x10

    iput v0, p0, Lc;->P:I

    return-void
.end method

.method D(I)V
    .locals 3

    sget-boolean v0, Lc;->af:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sput-boolean v1, Lc;->af:Z

    iget-object v0, p0, Lc;->l:[I

    iget-object v2, p0, Lc;->m:[I

    invoke-static {v0, v2}, Le;->a([I[I)I

    move-result v0

    div-int/2addr v0, p1

    shl-int/lit8 v0, v0, 0xa

    iget v2, p0, Lc;->o:I

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    if-le v2, v0, :cond_0

    iget v2, p0, Lc;->o:I

    invoke-static {v2}, Le;->c(I)I

    move-result v2

    mul-int v2, v2, v0

    iput v2, p0, Lc;->o:I

    :cond_0
    iget v0, p0, Lc;->o:I

    sput v0, Lc;->ae:I

    sget v0, Lc;->ag:I

    sub-int/2addr v0, p1

    sput v0, Lc;->ag:I

    sget v0, Lc;->ag:I

    if-gez v0, :cond_1

    sput v1, Lc;->ag:I

    :cond_1
    invoke-virtual {p0, p1}, Lc;->w(I)V

    return-void
.end method

.method E()Lc;
    .locals 4

    iget v0, p0, Lc;->A:I

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    return-object v2

    :cond_0
    iget v0, p0, Lc;->A:I

    if-eqz v0, :cond_2

    iget v0, p0, Lc;->A:I

    invoke-static {v0}, Le;->I(I)I

    move-result v0

    if-nez v0, :cond_1

    return-object v2

    :cond_1
    invoke-static {}, Le;->hY()Lc;

    move-result-object v0

    return-object v0

    :cond_2
    sget-object v0, Le;->dT:[Lc;

    sget v1, Lc;->O:I

    add-int/lit8 v3, v1, 0x1

    sput v3, Lc;->O:I

    sget-object v3, Le;->dT:[Lc;

    array-length v3, v3

    rem-int/2addr v1, v3

    aget-object v0, v0, v1

    iget v1, v0, Lc;->A:I

    invoke-static {v1}, Le;->I(I)I

    move-result v1

    if-nez v1, :cond_3

    return-object v2

    :cond_3
    return-object v0
.end method

.method E(I)V
    .locals 0

    invoke-virtual {p0, p1}, Lc;->x(I)V

    return-void
.end method

.method F()V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lc;->A:I

    iget v0, p0, Lc;->w:I

    or-int/lit16 v0, v0, 0x80

    iput v0, p0, Lc;->w:I

    return-void
.end method

.method F(I)Z
    .locals 3

    sget-boolean v0, Le;->fg:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const/16 v0, 0xb

    if-ne p1, v0, :cond_1

    sget-object p1, Le;->dX:Lc;

    invoke-virtual {p1}, Lc;->r()Z

    move-result p1

    if-eqz p1, :cond_6

    sget-object p1, Le;->dX:Lc;

    invoke-virtual {p1}, Lc;->t()V

    sput-boolean v1, Lc;->ab:Z

    goto :goto_2

    :cond_1
    sget-boolean v0, Le;->h:Z

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto :goto_2

    :goto_0
    :pswitch_1
    invoke-virtual {p0}, Lc;->Q()Z

    move-result p1

    if-eqz p1, :cond_2

    iget p1, p0, Lc;->p:I

    sget v2, Lc;->ae:I

    if-lt p1, v2, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    return v1

    :goto_1
    :pswitch_2
    invoke-virtual {p0}, Lc;->P()Z

    move-result p1

    if-eqz p1, :cond_3

    iget p1, p0, Lc;->p:I

    sget v2, Lc;->ae:I

    if-gt p1, v2, :cond_3

    const/4 v1, 0x1

    goto :goto_1

    :cond_3
    return v1

    :cond_4
    packed-switch p1, :pswitch_data_1

    goto :goto_2

    :pswitch_3
    invoke-virtual {p0}, Lc;->v()I

    move-result p1

    sget-object v0, Lc;->G:Lc;

    iget-object v0, v0, Lc;->l:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    invoke-static {p1, v0}, Le;->g(II)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const v0, 0x19220

    if-gt p1, v0, :cond_5

    invoke-virtual {p0}, Lc;->P()Z

    move-result p1

    return p1

    :cond_5
    invoke-virtual {p0}, Lc;->Q()Z

    move-result p1

    return p1

    :cond_6
    :goto_2
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
    .end packed-switch
.end method

.method G(I)I
    .locals 4

    sget-boolean v0, Lc;->ab:Z

    if-eqz v0, :cond_0

    sget v0, Lc;->ac:I

    if-nez v0, :cond_0

    sget v0, Lc;->ad:I

    const/high16 v1, 0x20000

    mul-int p1, p1, v1

    shr-int/lit8 p1, p1, 0xa

    sub-int/2addr v0, p1

    sput v0, Lc;->ad:I

    const/4 p1, 0x1

    return p1

    :cond_0
    invoke-virtual {p0}, Lc;->v()I

    move-result p1

    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    invoke-static {p1, v0}, Le;->g(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/high16 v2, -0x80000000

    const/4 v3, 0x0

    if-ne v2, p1, :cond_1

    return v3

    :cond_1
    const/16 p1, 0x6488

    if-lt v1, p1, :cond_3

    const p1, 0x19220

    if-le v1, p1, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {v0}, Le;->c(I)I

    move-result p1

    return p1

    :cond_3
    :goto_0
    return v3
.end method

.method G()V
    .locals 1

    iget v0, p0, Lc;->w:I

    or-int/lit16 v0, v0, 0x80

    iput v0, p0, Lc;->w:I

    invoke-virtual {p0}, Lc;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    iput v0, p0, Lc;->C:I

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lc;->f(I)V

    const/high16 v0, 0x1e0000

    iput v0, p0, Lc;->o:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x3

    iput v0, p0, Lc;->C:I

    :goto_0
    return-void
.end method

.method H()V
    .locals 1

    iget v0, p0, Lc;->w:I

    or-int/lit8 v0, v0, 0x60

    iput v0, p0, Lc;->w:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc;->Q:Z

    iput v0, p0, Lc;->R:I

    iput v0, p0, Lc;->T:I

    iput v0, p0, Lc;->Y:I

    return-void
.end method

.method H(I)V
    .locals 3

    invoke-virtual {p0, p1}, Lc;->w(I)V

    iget v0, p0, Lc;->x:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iput v1, p0, Lc;->p:I

    iget v0, p0, Lc;->h:I

    iget v1, p0, Lc;->i:I

    iget v2, p0, Lc;->B:I

    invoke-static {v0, v1, v2}, Le;->d(III)I

    move-result v0

    const/high16 v1, -0x80000000

    if-eq v1, v0, :cond_1

    iget-object v1, p0, Lc;->l:[I

    const/4 v2, 0x3

    aget v1, v1, v2

    invoke-virtual {p0, v1}, Lc;->I(I)Z

    move-result v1

    if-eqz v1, :cond_1

    const/high16 v1, 0x190000

    iput v1, p0, Lc;->p:I

    invoke-virtual {p0, p1, v0}, Lc;->h(II)Z

    move-result v0

    if-nez v0, :cond_0

    const/high16 v0, 0x320000

    iput v0, p0, Lc;->p:I

    :cond_0
    sget v0, Le;->cw:I

    iput v0, p0, Lc;->B:I

    goto :goto_0

    :pswitch_1
    iput v1, p0, Lc;->p:I

    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Lc;->x(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method I()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v1, 0x1

    const/4 v2, 0x4

    aput v2, v0, v1

    const/4 v1, 0x0

    const/16 v2, 0x1e

    aput v2, v0, v1

    sget-object v2, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    iput-object v0, p0, Lc;->U:[[I

    iput v1, p0, Lc;->V:I

    iput v1, p0, Lc;->W:I

    const/high16 v0, 0x1e0000

    iput v0, p0, Lc;->X:I

    return-void
.end method

.method I(I)Z
    .locals 6

    iget-object v0, p0, Lc;->g:[I

    const/4 v1, 0x4

    aget v0, v0, v1

    shr-int/lit8 v0, v0, 0x2

    iget-object v1, p0, Lc;->l:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-static {p1}, Le;->g(I)I

    move-result v3

    invoke-static {v0, v3}, Le;->c(II)I

    move-result v3

    add-int/2addr v1, v3

    iget-object v3, p0, Lc;->l:[I

    const/4 v4, 0x1

    aget v3, v3, v4

    invoke-static {p1}, Le;->f(I)I

    move-result p1

    invoke-static {v0, p1}, Le;->c(II)I

    move-result p1

    add-int/2addr v3, p1

    shr-int/lit8 p1, v1, 0x10

    shr-int/lit8 v0, v3, 0x10

    iget v5, p0, Lc;->B:I

    invoke-static {p1, v0, v5}, Le;->e(III)Z

    move-result p1

    if-nez p1, :cond_0

    return v2

    :cond_0
    invoke-static {p0, v1, v3}, Le;->a(Lc;II)Z

    move-result p1

    if-nez p1, :cond_1

    return v2

    :cond_1
    return v4
.end method

.method J()V
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[I

    iput-object v0, p0, Lc;->U:[[I

    return-void
.end method

.method J(I)V
    .locals 2

    iget v0, p0, Lc;->x:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    iget v0, p0, Lc;->x:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lc;->C:I

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    invoke-virtual {p0, p1}, Lc;->M(I)V

    goto :goto_1

    :pswitch_1
    invoke-virtual {p0, p1}, Lc;->L(I)V

    goto :goto_1

    :pswitch_2
    invoke-virtual {p0, p1}, Lc;->K(I)V

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Lc;->v(I)V

    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method K()Lc;
    .locals 2

    iget v0, p0, Lc;->d:I

    packed-switch v0, :pswitch_data_0

    const/16 v0, 0xc

    iget v1, p0, Lc;->d:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x6

    goto :goto_0

    :pswitch_0
    const/4 v0, 0x0

    return-object v0

    :cond_0
    const/4 v0, 0x4

    :goto_0
    invoke-static {v0}, Le;->oH(I)Lc;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_0
    .end packed-switch
.end method

.method K(I)V
    .locals 2

    invoke-virtual {p0, p1}, Lc;->H(I)V

    invoke-static {}, Le;->hY()Lc;

    move-result-object p1

    iget v0, p1, Lc;->A:I

    iget v1, p0, Lc;->A:I

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lc;->A:I

    invoke-static {v0}, Le;->I(I)I

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget v0, p1, Lc;->w:I

    and-int/lit8 v0, v0, 0x3

    if-eqz v0, :cond_2

    return-void

    :cond_2
    const/high16 v0, 0x320000

    invoke-virtual {p0, p1, v0}, Lc;->b(Lc;I)V

    return-void
.end method

.method L()V
    .locals 5

    const/4 v0, 0x0

    iput v0, p0, Lc;->o:I

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lc;->f(I)V

    iget-object v2, p0, Lc;->l:[I

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-static {v4, v2, v3}, Le;->a(I[ILc;)I

    const/16 v2, 0x3e8

    const/16 v3, 0xf

    invoke-static {v2, v3}, Le;->cl(II)V

    sget-object v2, Lc;->G:Lc;

    if-ne p0, v2, :cond_0

    sget-object v2, Le;->dX:Lc;

    iget-object v2, v2, Lc;->m:[I

    sget-object v3, Le;->dX:Lc;

    iget-object v3, v3, Lc;->l:[I

    aget v3, v3, v0

    aput v3, v2, v0

    sget-object v2, Le;->dX:Lc;

    iget-object v2, v2, Lc;->m:[I

    sget-object v3, Le;->dX:Lc;

    iget-object v3, v3, Lc;->l:[I

    aget v3, v3, v4

    aput v3, v2, v4

    sget-object v2, Le;->dX:Lc;

    iget-object v2, v2, Lc;->m:[I

    sget-object v3, Le;->dX:Lc;

    iget-object v3, v3, Lc;->l:[I

    aget v3, v3, v1

    aput v3, v2, v1

    sget-object v1, Le;->dX:Lc;

    invoke-virtual {v1}, Lc;->t()V

    sget-object v1, Le;->dX:Lc;

    iput v0, v1, Lc;->z:I

    sget-object v1, Le;->dX:Lc;

    invoke-virtual {v1}, Lc;->g()V

    :cond_0
    const/16 v1, 0x64

    iget-object v2, p0, Lc;->l:[I

    const/high16 v3, 0x320000

    invoke-static {v3, v1, v2, v0}, Le;->a(II[IZ)V

    return-void
.end method

.method L(I)V
    .locals 5

    iget-object v0, p0, Lc;->D:Lc;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc;->D:Lc;

    iget v0, v0, Lc;->w:I

    and-int/lit8 v0, v0, 0x3

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v0, p0, Lc;->D:Lc;

    invoke-virtual {p0, v0}, Lc;->b(Lc;)I

    move-result v0

    invoke-virtual {p0, p1}, Lc;->w(I)V

    iget v1, p0, Lc;->x:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    iput v3, p0, Lc;->p:I

    iget v1, p0, Lc;->B:I

    if-ge v0, v1, :cond_1

    invoke-virtual {p0, v2}, Lc;->f(I)V

    goto/16 :goto_1

    :cond_1
    iget-object v0, p0, Lc;->D:Lc;

    iget-object v0, v0, Lc;->l:[I

    aget v0, v0, v3

    iget-object v1, p0, Lc;->l:[I

    aget v1, v1, v3

    sub-int/2addr v0, v1

    iget-object v1, p0, Lc;->D:Lc;

    iget-object v1, v1, Lc;->l:[I

    aget v1, v1, v2

    iget-object v3, p0, Lc;->l:[I

    aget v2, v3, v2

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Le;->f(II)I

    move-result v0

    const/high16 v1, -0x80000000

    if-eq v1, v0, :cond_5

    iget-object v1, p0, Lc;->D:Lc;

    iget v1, v1, Lc;->o:I

    const v2, 0x13333

    invoke-static {v1, v2}, Le;->c(II)I

    move-result v1

    const/high16 v2, 0x320000

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lc;->p:I

    iget v1, p0, Lc;->p:I

    sget-object v2, Le;->fe:[[I

    iget-object v3, p0, Lc;->g:[I

    const/4 v4, 0x6

    aget v3, v3, v4

    aget-object v2, v2, v3

    const/4 v3, 0x5

    aget v2, v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Lc;->p:I

    invoke-virtual {p0, p1, v0}, Lc;->h(II)Z

    goto :goto_1

    :pswitch_1
    iput v3, p0, Lc;->p:I

    iget v1, p0, Lc;->B:I

    if-le v0, v1, :cond_2

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lc;->f(I)V

    goto :goto_1

    :cond_2
    iget v0, p0, Lc;->y:I

    const/16 v1, 0x3e8

    if-lt v0, v1, :cond_5

    invoke-virtual {p0}, Lc;->K()Lc;

    move-result-object v0

    sget-object v1, Lc;->a:[I

    invoke-virtual {p0, v0, v1}, Lc;->a(Lc;[I)Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lc;->a:[I

    aget v0, v0, v3

    sget-object v1, Lc;->a:[I

    aget v1, v1, v2

    invoke-virtual {p0, v0, v1}, Lc;->i(II)Lc;

    move-result-object v0

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_4

    iget-object v1, p0, Lc;->D:Lc;

    invoke-virtual {v0, v1}, Lc;->j(Lc;)V

    :cond_4
    invoke-virtual {p0, v3}, Lc;->f(I)V

    goto :goto_1

    :pswitch_2
    iput v3, p0, Lc;->p:I

    :cond_5
    :goto_1
    invoke-virtual {p0, p1}, Lc;->x(I)V

    return-void

    :cond_6
    :goto_2
    invoke-virtual {p0}, Lc;->V()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method M()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lc;->f(I)V

    iget v0, p0, Lc;->w:I

    and-int/lit16 v0, v0, -0x2001

    iput v0, p0, Lc;->w:I

    return-void
.end method

.method M(I)V
    .locals 7

    invoke-virtual {p0, p1}, Lc;->w(I)V

    iget v0, p0, Lc;->x:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_0

    goto :goto_4

    :pswitch_0
    const/4 v0, 0x0

    :goto_0
    iget-object v2, p0, Lc;->D:Lc;

    sget-object v3, Lc;->a:[I

    invoke-virtual {v2, v3}, Lc;->d([I)Z

    move-result v2

    const/high16 v3, 0x1e0000

    if-eqz v2, :cond_1

    iget-object v0, p0, Lc;->l:[I

    sget-object v4, Lc;->a:[I

    invoke-static {v0, v4}, Le;->a([I[I)I

    move-result v0

    if-le v0, v3, :cond_0

    goto :goto_1

    :cond_0
    iget-object v2, p0, Lc;->D:Lc;

    invoke-virtual {v2}, Lc;->N()V

    goto :goto_0

    :cond_1
    :goto_1
    if-nez v2, :cond_2

    goto :goto_3

    :cond_2
    div-int/2addr v0, v3

    iget-object v2, p0, Lc;->D:Lc;

    iget v2, v2, Lc;->W:I

    add-int/2addr v0, v2

    iget-object v2, p0, Lc;->D:Lc;

    const/4 v3, 0x2

    iget v2, v2, Lc;->o:I

    if-gt v0, v3, :cond_3

    invoke-static {v1, v2, v1, v3, v0}, Le;->a(IIIII)I

    move-result v0

    goto :goto_2

    :cond_3
    sget-object v4, Le;->fe:[[I

    iget-object v5, p0, Lc;->g:[I

    const/4 v6, 0x6

    aget v5, v5, v6

    aget-object v4, v4, v5

    const/4 v5, 0x5

    aget v4, v4, v5

    const/16 v5, 0x1e

    invoke-static {v0, v5}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v4, v3, v5, v0}, Le;->a(IIIII)I

    move-result v0

    :goto_2
    iput v0, p0, Lc;->p:I

    sget-object v0, Lc;->a:[I

    aget v0, v0, v1

    iget-object v2, p0, Lc;->l:[I

    aget v1, v2, v1

    sub-int/2addr v0, v1

    sget-object v1, Lc;->a:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    iget-object v3, p0, Lc;->l:[I

    aget v2, v3, v2

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Le;->f(II)I

    move-result v0

    const/high16 v1, -0x80000000

    if-eq v1, v0, :cond_4

    invoke-virtual {p0, p1, v0}, Lc;->h(II)Z

    goto :goto_4

    :goto_3
    :pswitch_1
    iput v1, p0, Lc;->p:I

    :cond_4
    :goto_4
    invoke-virtual {p0, p1}, Lc;->x(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method N()V
    .locals 2

    iget v0, p0, Lc;->V:I

    add-int/lit8 v0, v0, 0x1

    rem-int/lit8 v0, v0, 0x1e

    iput v0, p0, Lc;->V:I

    iget v0, p0, Lc;->W:I

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lc;->W:I

    return-void
.end method

.method N(I)V
    .locals 0

    invoke-virtual {p0, p1}, Lc;->J(I)V

    return-void
.end method

.method O()V
    .locals 2

    iget-object v0, p0, Lc;->g:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    invoke-virtual {p0, v0}, Lc;->e(I)V

    invoke-virtual {p0, v1}, Lc;->f(I)V

    const/4 v0, -0x1

    iput v0, p0, Lc;->A:I

    return-void
.end method

.method P()Z
    .locals 4

    invoke-virtual {p0}, Lc;->S()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget v0, p0, Lc;->w:I

    and-int/lit16 v0, v0, 0x200

    if-nez v0, :cond_1

    const/4 v0, 0x5

    goto :goto_0

    :cond_1
    const/4 v0, 0x6

    :goto_0
    sget v2, Lc;->aa:I

    const/4 v3, 0x0

    if-ge v2, v0, :cond_2

    sget v0, Lc;->aa:I

    add-int/2addr v0, v1

    sput v0, Lc;->aa:I

    sget-object v0, Lc;->Z:[I

    sget v2, Lc;->aa:I

    aget v0, v0, v2

    iput v0, p0, Lc;->p:I

    sput-boolean v3, Lc;->ab:Z

    return v1

    :cond_2
    return v3
.end method

.method Q()Z
    .locals 3

    invoke-virtual {p0}, Lc;->S()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    sget v0, Lc;->aa:I

    if-lez v0, :cond_2

    sget v0, Lc;->aa:I

    sub-int/2addr v0, v1

    sput v0, Lc;->aa:I

    sget-object v0, Lc;->Z:[I

    sget v2, Lc;->aa:I

    aget v0, v0, v2

    iput v0, p0, Lc;->p:I

    sget-boolean v0, Lc;->ab:Z

    if-nez v0, :cond_1

    sget v0, Lc;->aa:I

    if-nez v0, :cond_1

    sput-boolean v1, Lc;->ab:Z

    const/16 v0, 0x3e8

    sput v0, Lc;->ac:I

    const v0, 0x32440

    sput v0, Lc;->ad:I

    :cond_1
    return v1

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method R()I
    .locals 4

    sget-object v0, Le;->j:[Z

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    const/4 v2, -0x1

    if-eqz v0, :cond_1

    iget v0, p0, Lc;->o:I

    if-gez v0, :cond_0

    const/4 v1, -0x1

    :cond_0
    return v1

    :cond_1
    sget-object v0, Le;->j:[Z

    const/4 v3, 0x3

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_3

    iget v0, p0, Lc;->o:I

    if-gez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, -0x1

    :goto_0
    return v1

    :cond_3
    const/4 v0, 0x0

    return v0
.end method

.method S()Z
    .locals 1

    sget-boolean v0, Lc;->ab:Z

    if-eqz v0, :cond_0

    sget v0, Lc;->ac:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method T()V
    .locals 1

    invoke-virtual {p0}, Lc;->H()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lc;->b(Z)V

    return-void
.end method

.method U()V
    .locals 1

    iget v0, p0, Lc;->w:I

    or-int/lit8 v0, v0, 0x60

    iput v0, p0, Lc;->w:I

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lc;->b(Z)V

    return-void
.end method

.method V()V
    .locals 2

    const/4 v0, 0x2

    iget v1, p0, Lc;->C:I

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lc;->D:Lc;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc;->D:Lc;

    invoke-virtual {v0}, Lc;->J()V

    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lc;->C:I

    const/4 v0, 0x0

    iput-object v0, p0, Lc;->D:Lc;

    iget v0, p0, Lc;->w:I

    const v1, -0x10001

    and-int/2addr v0, v1

    iput v0, p0, Lc;->w:I

    return-void
.end method

.method W()V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lc;->A:I

    invoke-virtual {p0}, Lc;->U()V

    return-void
.end method

.method X()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lc;->b(Z)V

    return-void
.end method

.method Y()V
    .locals 4

    iget v0, p0, Lc;->y:I

    const/16 v1, 0x2710

    const/4 v2, 0x0

    if-le v0, v1, :cond_0

    invoke-virtual {p0, v2}, Lc;->b(Z)V

    return-void

    :cond_0
    sget-object v0, Le;->dX:Lc;

    sget-object v0, Lc;->G:Lc;

    if-eqz v0, :cond_1

    return-void

    :cond_1
    sget-object v0, Le;->dX:Lc;

    invoke-virtual {p0, v0}, Lc;->b(Lc;)I

    move-result v0

    iget-object v1, p0, Lc;->g:[I

    const/4 v3, 0x4

    aget v1, v1, v3

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v2}, Lc;->b(Z)V

    iget v0, p0, Lc;->B:I

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    sget-object v0, Le;->cC:[[I

    aget-object v0, v0, v3

    aget v0, v0, v2

    sget-object v1, Le;->cC:[[I

    aget-object v1, v1, v3

    const/4 v2, 0x5

    aget v1, v1, v2

    invoke-static {v0, v1}, Le;->o(II)Z

    goto :goto_1

    :pswitch_1
    const/16 v0, 0x23

    goto :goto_0

    :pswitch_2
    const/16 v0, 0x1e

    goto :goto_0

    :pswitch_3
    const/16 v0, 0xf

    :goto_0
    invoke-static {v0}, Le;->D(I)V

    :cond_2
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method Z()V
    .locals 0

    return-void
.end method

.method a(IIII)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lc;->w:I

    const/high16 v1, 0x10000000

    or-int/2addr v0, v1

    iput v0, p0, Lc;->w:I

    or-int/2addr p4, v1

    invoke-static {p1, p2, p3, p4}, Le;->a(IIII)Ljava/lang/Object;

    move-result-object p1

    iget p2, p0, Lc;->w:I

    const p3, -0x10000001

    and-int/2addr p2, p3

    iput p2, p0, Lc;->w:I

    return-object p1
.end method

.method a()V
    .locals 4

    iget v0, p0, Lc;->h:I

    iget v1, p0, Lc;->i:I

    invoke-virtual {p0, v0, v1}, Lc;->b(II)V

    const/4 v0, 0x0

    iput v0, p0, Lc;->f:I

    iput v0, p0, Lc;->o:I

    iput v0, p0, Lc;->p:I

    const/4 v1, 0x0

    move-object v2, v1

    check-cast v2, [[I

    iput-object v1, p0, Lc;->r:[[I

    iput v0, p0, Lc;->s:I

    iput-object v1, p0, Lc;->t:Lc;

    iput v0, p0, Lc;->u:I

    iput v0, p0, Lc;->w:I

    iput v0, p0, Lc;->x:I

    iput v0, p0, Lc;->y:I

    iget-object v2, p0, Lc;->g:[I

    const/4 v3, 0x2

    aget v2, v2, v3

    iput v2, p0, Lc;->z:I

    const/4 v2, -0x1

    iput v2, p0, Lc;->A:I

    iput v0, p0, Lc;->B:I

    iput v0, p0, Lc;->C:I

    iput-object v1, p0, Lc;->D:Lc;

    iget v0, p0, Lc;->d:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    invoke-virtual {p0}, Lc;->j()V

    goto :goto_0

    :pswitch_2
    invoke-virtual {p0}, Lc;->X()V

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0}, Lc;->W()V

    goto :goto_0

    :pswitch_4
    invoke-virtual {p0}, Lc;->U()V

    goto :goto_0

    :pswitch_5
    invoke-virtual {p0}, Lc;->T()V

    goto :goto_0

    :pswitch_6
    invoke-virtual {p0}, Lc;->H()V

    goto :goto_0

    :pswitch_7
    invoke-virtual {p0}, Lc;->G()V

    goto :goto_0

    :pswitch_8
    invoke-virtual {p0}, Lc;->F()V

    goto :goto_0

    :pswitch_9
    invoke-virtual {p0}, Lc;->D()V

    goto :goto_0

    :pswitch_a
    invoke-virtual {p0}, Lc;->C()V

    goto :goto_0

    :pswitch_b
    invoke-virtual {p0}, Lc;->n()V

    goto :goto_0

    :pswitch_c
    invoke-virtual {p0}, Lc;->A()V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_c
        :pswitch_b
        :pswitch_c
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method a(I)V
    .locals 1

    iget v0, p0, Lc;->w:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lc;->y:I

    add-int/2addr v0, p1

    iput v0, p0, Lc;->y:I

    iget v0, p0, Lc;->d:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    invoke-virtual {p0}, Lc;->Z()V

    goto :goto_0

    :pswitch_2
    invoke-virtual {p0}, Lc;->ab()V

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0}, Lc;->Y()V

    goto :goto_0

    :pswitch_4
    invoke-virtual {p0, p1}, Lc;->N(I)V

    goto :goto_0

    :pswitch_5
    invoke-virtual {p0, p1}, Lc;->J(I)V

    goto :goto_0

    :pswitch_6
    invoke-virtual {p0, p1}, Lc;->H(I)V

    goto :goto_0

    :pswitch_7
    invoke-virtual {p0, p1}, Lc;->C(I)V

    goto :goto_0

    :pswitch_8
    invoke-virtual {p0, p1}, Lc;->v(I)V

    goto :goto_0

    :pswitch_9
    invoke-virtual {p0, p1}, Lc;->u(I)V

    goto :goto_0

    :pswitch_a
    invoke-virtual {p0, p1}, Lc;->t(I)V

    goto :goto_0

    :pswitch_b
    invoke-virtual {p0, p1}, Lc;->o(I)V

    goto :goto_0

    :pswitch_c
    invoke-virtual {p0, p1}, Lc;->n(I)V

    goto :goto_0

    :pswitch_d
    invoke-virtual {p0, p1}, Lc;->m(I)Z

    goto :goto_0

    :pswitch_e
    invoke-virtual {p0, p1}, Lc;->i(I)V

    goto :goto_0

    :pswitch_f
    invoke-virtual {p0, p1}, Lc;->h(I)Z

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method a(Lc;I)V
    .locals 7

    const/4 v0, 0x2

    new-array v1, v0, [I

    const/4 v2, 0x1

    const/4 v3, 0x5

    aput v3, v1, v2

    const/4 v3, 0x0

    aput v0, v1, v3

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iget-object v4, p0, Lc;->l:[I

    aget-object v5, v1, v3

    const/4 v6, 0x3

    invoke-static {v4, v3, v5, v3, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v4, p1, Lc;->l:[I

    aget-object v2, v1, v2

    invoke-static {v4, v3, v2, v3, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v1}, Le;->a([[I)V

    iput v0, p0, Lc;->C:I

    iput-object p1, p0, Lc;->t:Lc;

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Lc;->f(I)V

    const/high16 p1, 0x1e0000

    iput p1, p0, Lc;->o:I

    invoke-virtual {p0, v1, p2}, Lc;->a([[II)V

    return-void
.end method

.method a(Ljavax/microedition/lcdui/Graphics;)V
    .locals 3

    iget v0, p0, Lc;->w:I

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lc;->d:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    invoke-virtual {p0, p1}, Lc;->b(Ljavax/microedition/lcdui/Graphics;)V

    goto :goto_0

    :pswitch_2
    invoke-virtual {p0, p1}, Lc;->h(Ljavax/microedition/lcdui/Graphics;)V

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0, p1}, Lc;->g(Ljavax/microedition/lcdui/Graphics;)V

    goto :goto_0

    :pswitch_4
    invoke-virtual {p0, p1}, Lc;->f(Ljavax/microedition/lcdui/Graphics;)V

    goto :goto_0

    :pswitch_5
    invoke-virtual {p0, p1}, Lc;->e(Ljavax/microedition/lcdui/Graphics;)V

    goto :goto_0

    :pswitch_6
    invoke-virtual {p0, p1}, Lc;->d(Ljavax/microedition/lcdui/Graphics;)V

    goto :goto_0

    :pswitch_7
    invoke-virtual {p0, p1}, Lc;->c(Ljavax/microedition/lcdui/Graphics;)V

    :goto_0
    iget v0, p0, Lc;->w:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_1

    iget v0, p0, Lc;->h:I

    iget v1, p0, Lc;->i:I

    const/16 v2, 0x1e3

    :goto_1
    invoke-static {p1, v2, v0, v1}, Le;->a(Ljavax/microedition/lcdui/Graphics;III)Z

    goto :goto_2

    :cond_1
    iget v0, p0, Lc;->w:I

    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_2

    iget v0, p0, Lc;->h:I

    iget v1, p0, Lc;->i:I

    const/16 v2, 0x213

    goto :goto_1

    :cond_2
    :goto_2
    sget-object v0, Lc;->G:Lc;

    if-ne p0, v0, :cond_3

    sget-object v0, Le;->dX:Lc;

    invoke-virtual {v0}, Lc;->s()Z

    move-result v0

    if-nez v0, :cond_3

    iget v0, p0, Lc;->h:I

    iget v1, p0, Lc;->i:I

    const/16 v2, 0x1de

    invoke-static {p1, v2, v0, v1}, Le;->a(Ljavax/microedition/lcdui/Graphics;III)Z

    :cond_3
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method a(Z)V
    .locals 2

    const/4 v0, 0x0

    move-object v1, v0

    check-cast v1, [[I

    iput-object v0, p0, Lc;->r:[[I

    iget v0, p0, Lc;->w:I

    const v1, -0x50001

    and-int/2addr v0, v1

    iput v0, p0, Lc;->w:I

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lc;->h()V

    :cond_0
    return-void
.end method

.method a([I)V
    .locals 6

    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    const v2, 0xc910

    const/4 v3, 0x4

    const/4 v4, 0x5

    if-le v0, v2, :cond_0

    const v2, 0x25b30

    if-lt v0, v2, :cond_1

    :cond_0
    const v2, 0x3ed50

    if-le v0, v2, :cond_2

    const v2, 0x57f70

    if-ge v0, v2, :cond_2

    :cond_1
    const/4 v3, 0x5

    const/4 v4, 0x4

    :cond_2
    iget-object v0, p0, Lc;->l:[I

    const/4 v2, 0x0

    aget v0, v0, v2

    iget-object v5, p0, Lc;->g:[I

    aget v5, v5, v3

    sub-int/2addr v0, v5

    const/4 v5, 0x1

    sub-int/2addr v0, v5

    aput v0, p1, v2

    iget-object v0, p0, Lc;->l:[I

    aget v0, v0, v2

    iget-object v2, p0, Lc;->g:[I

    aget v2, v2, v3

    add-int/2addr v0, v2

    add-int/2addr v0, v5

    const/4 v2, 0x2

    aput v0, p1, v2

    iget-object v0, p0, Lc;->l:[I

    aget v0, v0, v5

    iget-object v2, p0, Lc;->g:[I

    aget v2, v2, v4

    sub-int/2addr v0, v2

    sub-int/2addr v0, v5

    aput v0, p1, v5

    iget-object v0, p0, Lc;->l:[I

    aget v0, v0, v5

    iget-object v2, p0, Lc;->g:[I

    aget v2, v2, v4

    add-int/2addr v0, v2

    add-int/2addr v0, v5

    aput v0, p1, v1

    return-void
.end method

.method a([[II)V
    .locals 0

    iput-object p1, p0, Lc;->r:[[I

    iput p2, p0, Lc;->s:I

    const/4 p1, 0x0

    iput p1, p0, Lc;->u:I

    iget p1, p0, Lc;->w:I

    const/high16 p2, 0x50000

    or-int/2addr p1, p2

    iput p1, p0, Lc;->w:I

    return-void
.end method

.method a(II)Z
    .locals 1

    iget v0, p0, Lc;->w:I

    and-int/2addr v0, p1

    if-ne v0, p1, :cond_0

    iget p1, p0, Lc;->w:I

    and-int/2addr p1, p2

    if-nez p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method a(ILc;)Z
    .locals 2

    iget v0, p0, Lc;->z:I

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return p1

    :cond_0
    iget v0, p0, Lc;->w:I

    and-int/lit16 v0, v0, 0x400

    if-eqz v0, :cond_1

    mul-int/lit8 p1, p1, 0x5a

    div-int/lit8 p1, p1, 0x64

    :cond_1
    iget v0, p0, Lc;->d:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    invoke-virtual {p0, p2}, Lc;->u(Lc;)V

    goto :goto_0

    :pswitch_2
    invoke-virtual {p0, p2}, Lc;->s(Lc;)V

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0, p2}, Lc;->o(Lc;)V

    goto :goto_0

    :pswitch_4
    invoke-virtual {p0, p2}, Lc;->m(Lc;)V

    goto :goto_0

    :pswitch_5
    invoke-virtual {p0, p2}, Lc;->i(Lc;)V

    :goto_0
    invoke-virtual {p0, p1}, Lc;->g(I)Z

    move-result p1

    iget v0, p0, Lc;->z:I

    if-nez v0, :cond_5

    const/4 v0, 0x2

    iget v1, p2, Lc;->d:I

    if-eq v0, v1, :cond_2

    const/16 v0, 0x9

    iget v1, p2, Lc;->d:I

    if-ne v0, v1, :cond_4

    :cond_2
    invoke-virtual {p0}, Lc;->i()Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x4

    const/high16 v1, 0x30000

    invoke-static {v0, v1}, Le;->j(II)Z

    goto :goto_1

    :cond_3
    sget v0, Le;->as:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Le;->as:I

    :goto_1
    iget v0, p2, Lc;->A:I

    iget v1, p0, Lc;->A:I

    invoke-static {v0, v1}, Le;->n(II)V

    :cond_4
    invoke-static {p2}, Le;->d(Lc;)V

    :cond_5
    return p1

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method a(ILc;I)Z
    .locals 5

    invoke-virtual {p0, p2}, Lc;->b(Lc;)I

    move-result v0

    iget-object v1, p2, Lc;->l:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    iget-object v3, p0, Lc;->l:[I

    aget v3, v3, v2

    sub-int/2addr v1, v3

    iget-object p2, p2, Lc;->l:[I

    const/4 v3, 0x1

    aget p2, p2, v3

    iget-object v4, p0, Lc;->l:[I

    aget v4, v4, v3

    sub-int/2addr p2, v4

    invoke-virtual {p0, v1, p2}, Lc;->d(II)V

    iget p2, p0, Lc;->x:I

    const/4 v1, 0x2

    if-nez p2, :cond_1

    iput v2, p0, Lc;->o:I

    if-ge v0, p3, :cond_0

    return v3

    :cond_0
    invoke-virtual {p0, v1}, Lc;->f(I)V

    :cond_1
    iget p2, p0, Lc;->x:I

    if-ne p2, v1, :cond_4

    if-ge v0, p3, :cond_2

    invoke-virtual {p0, v2}, Lc;->f(I)V

    goto/16 :goto_0

    :cond_2
    const/high16 p2, 0x1e0000

    iput p2, p0, Lc;->o:I

    iget p2, p0, Lc;->o:I

    invoke-virtual {p0, p1, p2}, Lc;->f(II)V

    iget-object p1, p0, Lc;->l:[I

    aget p1, p1, v2

    shr-int/lit8 p1, p1, 0x10

    iget-object p2, p0, Lc;->l:[I

    aget p2, p2, v3

    shr-int/lit8 p2, p2, 0x10

    const/16 p3, 0x40

    invoke-virtual {p0, p1, p2, p3, v3}, Lc;->a(IIII)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p0, v2}, Lc;->f(I)V

    iget-object p2, p0, Lc;->l:[I

    iget-object v0, p0, Lc;->m:[I

    aget v0, v0, v2

    aput v0, p2, v2

    iget-object p2, p0, Lc;->l:[I

    iget-object v0, p0, Lc;->m:[I

    aget v0, v0, v3

    aput v0, p2, v3

    sget-object p2, Le;->b:Le;

    if-eq p1, p2, :cond_3

    move-object p2, p1

    check-cast p2, Lc;

    move-object v0, p2

    check-cast v0, Lc;

    invoke-virtual {p2}, Lc;->i()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc;->l:[I

    aget v0, v0, v2

    shr-int/lit8 v0, v0, 0x10

    iget-object v1, p0, Lc;->l:[I

    aget v1, v1, v3

    shr-int/lit8 v1, v1, 0x10

    invoke-virtual {p0, v0, v1, p3, v3}, Lc;->a(IIII)Ljava/lang/Object;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lc;->l:[I

    aget p3, p1, v2

    iget-object v0, p2, Lc;->l:[I

    aget v0, v0, v2

    iget-object v1, p0, Lc;->m:[I

    aget v1, v1, v2

    sub-int/2addr v0, v1

    invoke-static {v0}, Le;->c(I)I

    move-result v0

    const/high16 v1, 0x20000

    mul-int v0, v0, v1

    sub-int/2addr p3, v0

    aput p3, p1, v2

    iget-object p1, p0, Lc;->l:[I

    aget p3, p1, v3

    iget-object p2, p2, Lc;->l:[I

    aget p2, p2, v3

    iget-object v0, p0, Lc;->m:[I

    aget v0, v0, v3

    sub-int/2addr p2, v0

    invoke-static {p2}, Le;->c(I)I

    move-result p2

    mul-int p2, p2, v1

    sub-int/2addr p3, p2

    aput p3, p1, v3

    :cond_3
    invoke-virtual {p0}, Lc;->d()V

    :cond_4
    :goto_0
    return v2
.end method

.method a(Lc;)Z
    .locals 4

    iget v0, p0, Lc;->E:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-eq v2, v0, :cond_3

    iget v0, p1, Lc;->E:I

    if-ne v2, v0, :cond_0

    goto/16 :goto_1

    :cond_0
    iget v0, p0, Lc;->E:I

    const-string v2, "Unknown intersection body type: "

    const/4 v3, 0x1

    if-eq v3, v0, :cond_1

    iget v0, p0, Lc;->E:I

    if-eqz v0, :cond_1

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    iget v0, p0, Lc;->E:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p1

    :goto_0
    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Le;->a(Ljava/lang/String;)V

    return v1

    :cond_1
    iget v0, p1, Lc;->E:I

    if-eq v3, v0, :cond_2

    iget v0, p1, Lc;->E:I

    if-eqz v0, :cond_2

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v0

    iget p1, p1, Lc;->E:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p1

    goto :goto_0

    :cond_2
    iget v0, p0, Lc;->E:I

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    sget-object v0, Lc;->a:[I

    invoke-virtual {p0, v0}, Lc;->b([I)V

    iget v0, p1, Lc;->E:I

    packed-switch v0, :pswitch_data_1

    goto :goto_1

    :pswitch_1
    sget-object v0, Lc;->b:[I

    invoke-virtual {p1, v0}, Lc;->b([I)V

    sget-object p1, Lc;->a:[I

    sget-object v0, Lc;->b:[I

    invoke-static {p1, v0}, Le;->c([I[I)Z

    move-result p1

    return p1

    :pswitch_2
    sget-object v0, Lc;->b:[I

    invoke-virtual {p1, v0}, Lc;->a([I)V

    sget-object p1, Lc;->b:[I

    sget-object v0, Lc;->a:[I

    invoke-static {p1, v0}, Le;->d([I[I)Z

    move-result p1

    return p1

    :pswitch_3
    sget-object v0, Lc;->a:[I

    invoke-virtual {p0, v0}, Lc;->a([I)V

    iget v0, p1, Lc;->E:I

    packed-switch v0, :pswitch_data_2

    goto :goto_1

    :pswitch_4
    sget-object v0, Lc;->b:[I

    invoke-virtual {p1, v0}, Lc;->b([I)V

    sget-object p1, Lc;->a:[I

    sget-object v0, Lc;->b:[I

    invoke-static {p1, v0}, Le;->d([I[I)Z

    move-result p1

    return p1

    :pswitch_5
    sget-object v0, Lc;->b:[I

    invoke-virtual {p1, v0}, Lc;->a([I)V

    sget-object p1, Lc;->a:[I

    sget-object v0, Lc;->b:[I

    invoke-static {p1, v0}, Le;->e([I[I)Z

    move-result p1

    return p1

    :cond_3
    :goto_1
    return v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
    .end packed-switch
.end method

.method a(Lc;[I)Z
    .locals 10

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    iget-object v1, p1, Lc;->g:[I

    const/4 v2, 0x4

    aget v1, v1, v2

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x2

    if-ge v3, v4, :cond_3

    packed-switch v3, :pswitch_data_0

    const/4 v4, 0x0

    goto :goto_2

    :pswitch_0
    iget-object v4, p0, Lc;->g:[I

    aget v4, v4, v2

    goto :goto_1

    :pswitch_1
    iget-object v4, p0, Lc;->g:[I

    const/4 v5, 0x5

    aget v4, v4, v5

    :goto_1
    add-int/2addr v4, v1

    :goto_2
    const/4 v5, 0x0

    :goto_3
    if-ge v5, v2, :cond_2

    iget-object v6, p0, Lc;->l:[I

    aget v6, v6, v0

    iget-object v7, p0, Lc;->l:[I

    const/4 v8, 0x1

    aget v7, v7, v8

    packed-switch v5, :pswitch_data_1

    goto :goto_4

    :pswitch_2
    sub-int/2addr v7, v4

    goto :goto_4

    :pswitch_3
    sub-int/2addr v6, v4

    goto :goto_4

    :pswitch_4
    add-int/2addr v7, v4

    goto :goto_4

    :pswitch_5
    add-int/2addr v6, v4

    :goto_4
    iget-object v9, p1, Lc;->l:[I

    aput v6, v9, v0

    iget-object v9, p1, Lc;->l:[I

    aput v7, v9, v8

    const/16 v9, 0x40

    invoke-virtual {p1, v9, v8}, Lc;->e(II)Ljava/lang/Object;

    move-result-object v9

    if-nez v9, :cond_1

    shr-int/lit8 p1, v6, 0x10

    aput p1, p2, v0

    shr-int/lit8 p1, v7, 0x10

    aput p1, p2, v8

    return v8

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    const-string p1, "Vehicle_GetLeavingPoint(): Can\'t find leaving point"

    invoke-static {p1}, Le;->a(Ljava/lang/String;)V

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method aa()Z
    .locals 1

    iget v0, p0, Lc;->B:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method ab()V
    .locals 2

    iget v0, p0, Lc;->e:I

    const/16 v1, 0x28

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lc;->Z()V

    :cond_0
    return-void
.end method

.method b(Lc;)I
    .locals 3

    iget-object v0, p1, Lc;->l:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v2, p0, Lc;->l:[I

    aget v1, v2, v1

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget-object p1, p1, Lc;->l:[I

    const/4 v1, 0x1

    aget p1, p1, v1

    iget-object v2, p0, Lc;->l:[I

    aget v1, v2, v1

    sub-int/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method b()V
    .locals 1

    invoke-virtual {p0}, Lc;->a()V

    const/4 v0, -0x1

    iput v0, p0, Lc;->E:I

    iget v0, p0, Lc;->d:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    const/4 v0, 0x0

    iput v0, p0, Lc;->E:I

    invoke-static {p0, v0}, Le;->a(Lc;I)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method b(II)V
    .locals 2

    iget-object v0, p0, Lc;->l:[I

    shl-int/lit8 p1, p1, 0x10

    const/4 v1, 0x0

    aput p1, v0, v1

    iget-object p1, p0, Lc;->l:[I

    const/4 v0, 0x1

    shl-int/lit8 p2, p2, 0x10

    aput p2, p1, v0

    invoke-virtual {p0}, Lc;->d()V

    return-void
.end method

.method b(Lc;I)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lc;->C:I

    iput-object p1, p0, Lc;->D:Lc;

    iput p2, p0, Lc;->B:I

    const/4 p1, 0x2

    invoke-virtual {p0, p1}, Lc;->f(I)V

    return-void
.end method

.method b(Ljavax/microedition/lcdui/Graphics;)V
    .locals 3

    sget v0, Le;->fd:I

    if-lez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lc;->h:I

    iget v1, p0, Lc;->i:I

    const/16 v2, 0x221

    invoke-static {p1, v2, v0, v1}, Le;->a(Ljavax/microedition/lcdui/Graphics;III)Z

    return-void
.end method

.method b(Z)V
    .locals 1

    iget v0, p0, Lc;->w:I

    if-eqz p1, :cond_0

    and-int/lit8 p1, v0, -0x2

    goto :goto_0

    :cond_0
    or-int/lit8 p1, v0, 0x1

    :goto_0
    iput p1, p0, Lc;->w:I

    return-void
.end method

.method b([I)V
    .locals 3

    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    aput v0, p1, v1

    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    aput v0, p1, v1

    iget-object v0, p0, Lc;->g:[I

    const/4 v2, 0x4

    aget v0, v0, v2

    add-int/2addr v0, v1

    const/4 v1, 0x2

    aput v0, p1, v1

    return-void
.end method

.method b(I)Z
    .locals 2

    iget v0, p0, Lc;->w:I

    and-int/lit8 v0, v0, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget v0, p0, Lc;->d:I

    sparse-switch v0, :sswitch_data_0

    return v1

    :sswitch_0
    invoke-virtual {p0, p1}, Lc;->F(I)Z

    move-result p1

    return p1

    :sswitch_1
    invoke-virtual {p0, p1}, Lc;->j(I)Z

    move-result p1

    return p1

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_1
        0x9 -> :sswitch_0
    .end sparse-switch
.end method

.method b(ILc;)Z
    .locals 4

    invoke-static {p1, p0, p2}, Le;->a(ILc;Lc;)[I

    move-result-object p2

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    :cond_0
    iget v1, p0, Lc;->x:I

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-ne v1, v2, :cond_1

    return v3

    :cond_1
    iput v0, p0, Lc;->o:I

    aget v1, p2, v0

    iget-object v2, p0, Lc;->l:[I

    aget v0, v2, v0

    sub-int/2addr v1, v0

    aget p2, p2, v3

    iget-object v0, p0, Lc;->l:[I

    aget v0, v0, v3

    sub-int/2addr p2, v0

    invoke-virtual {p0, v1, p2}, Lc;->d(II)V

    iput p1, p0, Lc;->B:I

    invoke-static {p1}, Le;->ol(I)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p1, 0x7

    goto :goto_0

    :cond_2
    const/4 p1, 0x6

    :goto_0
    invoke-virtual {p0, p1}, Lc;->f(I)V

    return v3
.end method

.method c([I)I
    .locals 3

    const/4 v0, 0x0

    aget v1, p1, v0

    iget-object v2, p0, Lc;->l:[I

    aget v0, v2, v0

    sub-int/2addr v1, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/4 v1, 0x1

    aget p1, p1, v1

    iget-object v2, p0, Lc;->l:[I

    aget v1, v2, v1

    sub-int/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method c(I)V
    .locals 2

    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x3

    invoke-static {p1}, Le;->i(I)I

    move-result p1

    aput p1, v0, v1

    return-void
.end method

.method c(II)V
    .locals 2

    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    iget-object p1, p0, Lc;->l:[I

    const/4 v0, 0x1

    aput p2, p1, v0

    invoke-virtual {p0}, Lc;->d()V

    return-void
.end method

.method c(Lc;)V
    .locals 2

    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    shr-int/lit8 v0, v0, 0x10

    iput v0, p0, Lc;->h:I

    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    shr-int/lit8 v0, v0, 0x10

    iput v0, p0, Lc;->i:I

    iget-object v0, p0, Lc;->r:[[I

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    iget v0, p1, Lc;->w:I

    and-int/lit16 v0, v0, 0x80

    if-nez v0, :cond_1

    :cond_0
    iget-object v0, p0, Lc;->l:[I

    iget-object v1, p0, Lc;->m:[I

    invoke-static {v0, v1}, Le;->a([I[I)I

    move-result v0

    iget v1, p0, Lc;->v:I

    add-int/2addr v1, v0

    iput v1, p0, Lc;->u:I

    :cond_1
    iget v0, p0, Lc;->d:I

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    invoke-virtual {p0, p1}, Lc;->p(Lc;)V

    goto :goto_0

    :sswitch_1
    invoke-virtual {p0, p1}, Lc;->g(Lc;)V

    :goto_0
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_1
        0x9 -> :sswitch_0
        0xb -> :sswitch_0
    .end sparse-switch
.end method

.method c(Ljavax/microedition/lcdui/Graphics;)V
    .locals 7

    const/16 v0, 0x8

    iget v1, p0, Lc;->x:I

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lc;->h:I

    iget v1, p0, Lc;->i:I

    const/16 v2, 0x1ae

    invoke-static {p1, v2, v0, v1}, Le;->a(Ljavax/microedition/lcdui/Graphics;III)Z

    iget v0, p0, Lc;->x:I

    const/16 v1, 0xa

    if-eq v1, v0, :cond_1

    iget v0, p0, Lc;->x:I

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    :goto_0
    sget-object v2, Le;->ac:[[[S

    iget-object v3, p0, Lc;->g:[I

    const/4 v4, 0x1

    aget v3, v3, v4

    add-int/2addr v3, v0

    aget-object v2, v2, v3

    iget-object v3, p0, Lc;->l:[I

    const/4 v4, 0x3

    aget v3, v3, v4

    array-length v5, v2

    const/4 v6, 0x0

    invoke-static {v3, v5, v6}, Le;->a(IIZ)I

    move-result v3

    aget-object v2, v2, v3

    iget v3, p0, Lc;->y:I

    array-length v5, v2

    mul-int v3, v3, v5

    div-int/lit16 v3, v3, 0x320

    array-length v5, v2

    rem-int/2addr v3, v5

    aget-short v2, v2, v3

    iget v3, p0, Lc;->h:I

    iget v5, p0, Lc;->i:I

    invoke-static {p1, v2, v3, v5}, Le;->a(Ljavax/microedition/lcdui/Graphics;III)Z

    sget-object v2, Le;->dX:Lc;

    if-ne v2, p0, :cond_2

    return-void

    :cond_2
    iget v2, p0, Lc;->A:I

    if-gez v2, :cond_3

    return-void

    :cond_3
    iget v2, p0, Lc;->d:I

    sparse-switch v2, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    sget-object v2, Le;->ac:[[[S

    add-int/2addr v0, v1

    iget v3, p0, Lc;->A:I

    mul-int/lit8 v3, v3, 0xa

    add-int/2addr v0, v3

    aget-object v0, v2, v0

    iget-object v1, p0, Lc;->l:[I

    aget v1, v1, v4

    array-length v2, v0

    invoke-static {v1, v2, v6}, Le;->a(IIZ)I

    move-result v1

    aget-object v0, v0, v1

    iget v1, p0, Lc;->y:I

    array-length v2, v0

    mul-int v1, v1, v2

    div-int/lit16 v1, v1, 0x320

    array-length v2, v0

    rem-int/2addr v1, v2

    aget-short v0, v0, v1

    iget v1, p0, Lc;->h:I

    iget v2, p0, Lc;->i:I

    invoke-static {p1, v0, v1, v2}, Le;->a(Ljavax/microedition/lcdui/Graphics;III)Z

    :goto_1
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_0
        0x5 -> :sswitch_0
        0x7 -> :sswitch_0
    .end sparse-switch
.end method

.method c(Z)V
    .locals 1

    iget v0, p0, Lc;->w:I

    if-eqz p1, :cond_0

    const p1, -0x100001

    and-int/2addr p1, v0

    goto :goto_0

    :cond_0
    const/high16 p1, 0x100000

    or-int/2addr p1, v0

    :goto_0
    iput p1, p0, Lc;->w:I

    return-void
.end method

.method d(Lc;)I
    .locals 5

    sget-short v0, Le;->dK:S

    sget v1, Le;->dM:I

    mul-int v0, v0, v1

    sget-short v1, Le;->dL:S

    sget v2, Le;->dN:I

    mul-int v1, v1, v2

    add-int/2addr v0, v1

    iget-object v1, p0, Lc;->D:Lc;

    iget v2, p0, Lc;->d:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v1, p1, :cond_0

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    mul-int/lit8 v0, v0, 0x2

    goto :goto_1

    :pswitch_2
    mul-int/lit8 v0, v0, 0x4

    goto :goto_1

    :pswitch_3
    mul-int/lit8 v0, v0, 0x3

    goto :goto_1

    :cond_0
    packed-switch v2, :pswitch_data_1

    :goto_0
    :pswitch_4
    const/4 v0, 0x0

    goto :goto_1

    :pswitch_5
    mul-int/lit8 v0, v0, 0x1

    :goto_1
    if-lez v0, :cond_1

    iget v1, p0, Lc;->w:I

    and-int/lit8 v1, v1, 0x3

    if-eqz v1, :cond_1

    return v4

    :cond_1
    iget-object v1, p0, Lc;->l:[I

    aget v1, v1, v4

    iget-object v2, p1, Lc;->l:[I

    aget v2, v2, v4

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    iget-object v2, p0, Lc;->l:[I

    aget v2, v2, v3

    iget-object p1, p1, Lc;->l:[I

    aget p1, p1, v3

    sub-int/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sub-int/2addr v0, p1

    return v0

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_5
        :pswitch_0
        :pswitch_5
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x3
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_5
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

.method d()V
    .locals 2

    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    shr-int/lit8 v0, v0, 0x10

    iput v0, p0, Lc;->h:I

    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    shr-int/lit8 v0, v0, 0x10

    iput v0, p0, Lc;->i:I

    iget v0, p0, Lc;->w:I

    const/high16 v1, 0x20000

    and-int/2addr v0, v1

    if-nez v0, :cond_0

    iget v0, p0, Lc;->i:I

    iput v0, p0, Lc;->j:I

    :cond_0
    return-void
.end method

.method d(II)V
    .locals 0

    invoke-static {p1, p2}, Le;->f(II)I

    move-result p1

    invoke-virtual {p0, p1}, Lc;->c(I)V

    return-void
.end method

.method d(Ljavax/microedition/lcdui/Graphics;)V
    .locals 0

    invoke-virtual {p0, p1}, Lc;->c(Ljavax/microedition/lcdui/Graphics;)V

    return-void
.end method

.method d(Z)V
    .locals 4

    sget-object v0, Lc;->G:Lc;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    sget-object v0, Lc;->G:Lc;

    iget v0, v0, Lc;->w:I

    and-int/lit16 v0, v0, 0x2000

    if-eqz v0, :cond_1

    sget-object p1, Le;->Q:[Ljava/lang/String;

    const/16 v0, 0x91

    aget-object p1, p1, v0

    invoke-static {p1}, Le;->d(Ljava/lang/String;)V

    return-void

    :cond_1
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lc;->f(I)V

    const/4 v1, 0x0

    if-nez p1, :cond_4

    sget-object p1, Lc;->G:Lc;

    iget p1, p1, Lc;->c:I

    invoke-static {p1}, Le;->oc(I)V

    const/4 p1, 0x5

    sget v2, Le;->dY:I

    if-eq p1, v2, :cond_4

    sget-object p1, Lc;->G:Lc;

    iget p1, p1, Lc;->d:I

    if-eq p1, v0, :cond_4

    sget-object p1, Lc;->G:Lc;

    iget p1, p1, Lc;->x:I

    if-eqz p1, :cond_4

    sget-object p1, Lc;->G:Lc;

    iget p1, p1, Lc;->d:I

    const/16 v0, 0xc

    const/16 v2, 0xb

    if-eq v2, p1, :cond_2

    sget-object p1, Lc;->G:Lc;

    iget p1, p1, Lc;->d:I

    if-eq v0, p1, :cond_2

    const/16 p1, 0x64

    invoke-static {p1}, Le;->b(I)I

    move-result p1

    const/16 v2, 0x32

    if-ge p1, v2, :cond_2

    const/16 p1, 0x7530

    invoke-static {v1, p1}, Le;->a(ZI)V

    goto :goto_0

    :cond_2
    sget-object p1, Lc;->G:Lc;

    iget v2, p0, Lc;->h:I

    iget v3, p0, Lc;->i:I

    invoke-virtual {p1, v2, v3}, Lc;->i(II)Lc;

    sget-object p1, Lc;->G:Lc;

    iget p1, p1, Lc;->d:I

    if-ne v0, p1, :cond_3

    const/4 p1, 0x4

    const/high16 v0, 0x30000

    invoke-static {p1, v0}, Le;->j(II)Z

    :cond_3
    :goto_0
    invoke-static {p0}, Le;->d(Lc;)V

    sget p1, Le;->au:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Le;->au:I

    :cond_4
    const/4 p1, 0x0

    iput-object p1, p0, Lc;->D:Lc;

    sget-object p1, Lc;->G:Lc;

    invoke-static {p0, p1}, Le;->c(Lc;Lc;)V

    sget-object p1, Le;->fc:Lc;

    if-eqz p1, :cond_5

    invoke-static {}, Le;->iP()Z

    move-result p1

    if-nez p1, :cond_5

    const/4 p1, -0x1

    invoke-static {p1}, Le;->ph(I)V

    :cond_5
    sget-object p1, Lc;->G:Lc;

    iget v0, p0, Lc;->A:I

    invoke-virtual {p1, v0}, Lc;->B(I)V

    iput v1, p0, Lc;->o:I

    invoke-virtual {p0, v1}, Lc;->b(Z)V

    sget-object p1, Lc;->G:Lc;

    iget v0, p1, Lc;->w:I

    const/high16 v1, 0x40000

    or-int/2addr v0, v1

    iput v0, p1, Lc;->w:I

    return-void
.end method

.method d(I)Z
    .locals 4

    iget-object v0, p0, Lc;->r:[[I

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget v0, p0, Lc;->w:I

    and-int/lit16 v0, v0, 0x4000

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lc;->u:I

    iput v0, p0, Lc;->v:I

    iget-object v0, p0, Lc;->r:[[I

    invoke-static {v0}, Le;->b([[I)I

    move-result v0

    iget v2, p0, Lc;->u:I

    sub-int/2addr v0, v2

    iget v2, p0, Lc;->s:I

    const/4 v3, 0x1

    if-gt v0, v2, :cond_1

    invoke-virtual {p0, v3}, Lc;->a(Z)V

    return v1

    :cond_1
    iget v0, p0, Lc;->u:I

    iget v2, p0, Lc;->o:I

    mul-int v2, v2, p1

    shr-int/lit8 p1, v2, 0xa

    add-int/2addr v0, p1

    iput v0, p0, Lc;->u:I

    iget-object p1, p0, Lc;->r:[[I

    iget v0, p0, Lc;->u:I

    invoke-static {p1, v0, v1}, Le;->a([[III)I

    move-result p1

    const/high16 v0, -0x80000000

    if-ne p1, v0, :cond_2

    invoke-virtual {p0, v3}, Lc;->a(Z)V

    return v1

    :cond_2
    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x3

    aput p1, v0, v1

    iget-object p1, p0, Lc;->l:[I

    iget-object v0, p0, Lc;->r:[[I

    iget v1, p0, Lc;->u:I

    invoke-static {p1, v0, v1}, Le;->a([I[[II)V

    invoke-virtual {p0}, Lc;->d()V

    return v3

    :cond_3
    :goto_0
    return v1
.end method

.method d([I)Z
    .locals 3

    iget-object v0, p0, Lc;->U:[[I

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget v0, p0, Lc;->W:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lc;->U:[[I

    iget v2, p0, Lc;->V:I

    aget-object v0, v0, v2

    const/4 v2, 0x3

    invoke-static {v0, v1, p1, v1, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v1
.end method

.method e(II)Ljava/lang/Object;
    .locals 0

    invoke-static {p0, p1, p2}, Le;->c(Lc;II)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method e(I)V
    .locals 1

    iget v0, p0, Lc;->d:I

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lc;->d:I

    return-void
.end method

.method e(Lc;)V
    .locals 4

    iget p1, p0, Lc;->d:I

    const/4 v0, 0x0

    const/16 v1, 0xa

    packed-switch p1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget p1, p0, Lc;->h:I

    iget v2, p0, Lc;->i:I

    const/4 v3, 0x3

    goto :goto_0

    :pswitch_1
    iget p1, p0, Lc;->h:I

    iget v2, p0, Lc;->i:I

    const/4 v3, 0x2

    :goto_0
    invoke-static {v3, p1, v2, v1, v0}, Le;->a(IIIILc;)I

    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method e(Ljavax/microedition/lcdui/Graphics;)V
    .locals 5

    iget v0, p0, Lc;->w:I

    and-int/lit8 v0, v0, 0x2

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Le;->ac:[[[S

    const/16 v3, 0x58

    aget-object v0, v0, v3

    iget-object v3, p0, Lc;->l:[I

    aget v1, v3, v1

    array-length v3, v0

    invoke-static {v1, v3, v2}, Le;->a(IIZ)I

    move-result v1

    aget-object v0, v0, v1

    aget-short v0, v0, v2

    iget v1, p0, Lc;->h:I

    iget v2, p0, Lc;->i:I

    invoke-static {p1, v0, v1, v2}, Le;->a(Ljavax/microedition/lcdui/Graphics;III)Z

    return-void

    :cond_0
    sget-object v0, Le;->ac:[[[S

    iget-object v3, p0, Lc;->g:[I

    const/4 v4, 0x1

    aget v3, v3, v4

    aget-object v0, v0, v3

    array-length v3, v0

    if-eqz v3, :cond_1

    iget-object v3, p0, Lc;->l:[I

    aget v1, v3, v1

    array-length v3, v0

    invoke-static {v1, v3, v2}, Le;->a(IIZ)I

    move-result v1

    aget-object v0, v0, v1

    aget-short v0, v0, v2

    iget v1, p0, Lc;->h:I

    iget v2, p0, Lc;->i:I

    invoke-static {p1, v0, v1, v2}, Le;->a(Ljavax/microedition/lcdui/Graphics;III)Z

    :cond_1
    return-void
.end method

.method e()Z
    .locals 3

    const/4 v0, -0x1

    iget v1, p0, Lc;->q:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    return v2

    :cond_0
    iget v0, p0, Lc;->q:I

    invoke-static {v0}, Le;->oJ(I)[[I

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Lc;->a([[II)V

    const/4 v0, 0x1

    return v0
.end method

.method f(I)V
    .locals 1

    iget v0, p0, Lc;->x:I

    if-ne p1, v0, :cond_0

    return-void

    :cond_0
    iput p1, p0, Lc;->x:I

    const/4 p1, 0x0

    iput p1, p0, Lc;->y:I

    return-void
.end method

.method f(II)V
    .locals 4

    if-nez p2, :cond_0

    return-void

    :cond_0
    mul-int p2, p2, p1

    shr-int/lit8 p1, p2, 0xa

    iget-object p2, p0, Lc;->l:[I

    const/4 v0, 0x0

    aget v1, p2, v0

    iget-object v2, p0, Lc;->l:[I

    const/4 v3, 0x3

    aget v2, v2, v3

    invoke-static {v2}, Le;->g(I)I

    move-result v2

    invoke-static {p1, v2}, Le;->c(II)I

    move-result v2

    add-int/2addr v1, v2

    aput v1, p2, v0

    iget-object p2, p0, Lc;->l:[I

    const/4 v0, 0x1

    aget v1, p2, v0

    iget-object v2, p0, Lc;->l:[I

    aget v2, v2, v3

    invoke-static {v2}, Le;->f(I)I

    move-result v2

    invoke-static {p1, v2}, Le;->c(II)I

    move-result p1

    add-int/2addr v1, p1

    aput v1, p2, v0

    return-void
.end method

.method f(Lc;)V
    .locals 4

    iget p1, p0, Lc;->d:I

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget p1, p0, Lc;->h:I

    iget v0, p0, Lc;->i:I

    const/16 v1, 0xa

    const/4 v2, 0x0

    const/4 v3, 0x2

    invoke-static {v3, p1, v0, v1, v2}, Le;->a(IIIILc;)I

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method f(Ljavax/microedition/lcdui/Graphics;)V
    .locals 0

    invoke-virtual {p0, p1}, Lc;->e(Ljavax/microedition/lcdui/Graphics;)V

    return-void
.end method

.method f(Z)V
    .locals 0

    sput-boolean p1, Lc;->ai:Z

    return-void
.end method

.method f()Z
    .locals 2

    iget v0, p0, Lc;->w:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method g()V
    .locals 2

    iget v0, p0, Lc;->w:I

    const v1, 0x104002

    or-int/2addr v0, v1

    iput v0, p0, Lc;->w:I

    iget v0, p0, Lc;->d:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lc;->L()V

    goto :goto_0

    :pswitch_1
    invoke-virtual {p0}, Lc;->z()V

    goto :goto_0

    :pswitch_2
    invoke-virtual {p0}, Lc;->k()V

    :goto_0
    iget v0, p0, Lc;->c:I

    invoke-static {v0}, Le;->og(I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method g(Lc;)V
    .locals 1

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget v0, p1, Lc;->o:I

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget p1, p1, Lc;->w:I

    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_2

    return-void

    :cond_2
    const/high16 p1, -0x80000000

    invoke-virtual {p0}, Lc;->v()I

    move-result v0

    if-eq p1, v0, :cond_3

    const/4 p1, 0x1

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    :goto_0
    sput-boolean p1, Lc;->K:Z

    return-void
.end method

.method g(Ljavax/microedition/lcdui/Graphics;)V
    .locals 3

    iget v0, p0, Lc;->B:I

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget v0, p0, Lc;->h:I

    iget v1, p0, Lc;->i:I

    const/16 v2, 0x1f7

    goto :goto_0

    :pswitch_1
    iget v0, p0, Lc;->h:I

    iget v1, p0, Lc;->i:I

    const/16 v2, 0x1e2

    :goto_0
    invoke-static {p1, v2, v0, v1}, Le;->a(Ljavax/microedition/lcdui/Graphics;III)Z

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method g(I)Z
    .locals 3

    iget v0, p0, Lc;->z:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    iget v0, p0, Lc;->w:I

    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_1

    return v1

    :cond_1
    iget v0, p0, Lc;->d:I

    const/4 v2, 0x2

    if-eq v0, v2, :cond_2

    iget v0, p0, Lc;->d:I

    const/16 v2, 0x9

    if-ne v0, v2, :cond_3

    :cond_2
    sget-boolean v0, Lc;->I:Z

    if-eqz v0, :cond_3

    return v1

    :cond_3
    iget v0, p0, Lc;->z:I

    sub-int/2addr v0, p1

    iput v0, p0, Lc;->z:I

    iget v0, p0, Lc;->z:I

    if-gtz v0, :cond_4

    iput v1, p0, Lc;->z:I

    invoke-virtual {p0}, Lc;->g()V

    :cond_4
    if-lez p1, :cond_5

    const/4 v1, 0x1

    :cond_5
    return v1
.end method

.method g(II)Z
    .locals 0

    invoke-virtual {p0, p1, p2}, Lc;->b(II)V

    invoke-virtual {p0}, Lc;->a()V

    const/4 p1, 0x1

    return p1
.end method

.method h()V
    .locals 1

    iget v0, p0, Lc;->d:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0}, Lc;->M()V

    goto :goto_0

    :pswitch_1
    invoke-virtual {p0}, Lc;->l()V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method h(Lc;)V
    .locals 4

    iget v0, p0, Lc;->x:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v2, p1, Lc;->l:[I

    aget v1, v2, v1

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget-object v1, p0, Lc;->l:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    iget-object v3, p1, Lc;->l:[I

    aget v2, v3, v2

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/high16 v1, 0x460000

    if-le v0, v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0, p1}, Lc;->i(Lc;)V

    return-void
.end method

.method h(Ljavax/microedition/lcdui/Graphics;)V
    .locals 0

    return-void
.end method

.method h(I)Z
    .locals 5

    iget v0, p0, Lc;->x:I

    const/4 v1, 0x1

    const/4 v2, 0x3

    if-ne v0, v2, :cond_0

    return v1

    :cond_0
    iget-object v0, p0, Lc;->m:[I

    iget-object v3, p0, Lc;->l:[I

    const/4 v4, 0x0

    aget v3, v3, v4

    aput v3, v0, v4

    iget-object v0, p0, Lc;->m:[I

    iget-object v3, p0, Lc;->l:[I

    aget v3, v3, v1

    aput v3, v0, v1

    iget-object v0, p0, Lc;->m:[I

    iget-object v3, p0, Lc;->l:[I

    aget v3, v3, v2

    aput v3, v0, v2

    iget v0, p0, Lc;->x:I

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget v0, p0, Lc;->B:I

    iget v1, p0, Lc;->y:I

    invoke-static {v0, v1}, Le;->cf(II)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :pswitch_1
    iget v0, p0, Lc;->B:I

    iget v1, p0, Lc;->y:I

    invoke-static {v0, v1}, Le;->cf(II)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lc;->f(I)V

    goto :goto_1

    :pswitch_2
    iget v0, p0, Lc;->y:I

    const/16 v1, 0x3e8

    if-le v0, v1, :cond_2

    :goto_0
    invoke-virtual {p0, v4}, Lc;->f(I)V

    goto :goto_1

    :pswitch_3
    iget p1, p0, Lc;->y:I

    const/16 v0, 0xbb8

    if-le p1, v0, :cond_1

    invoke-virtual {p0, v4}, Lc;->f(I)V

    :cond_1
    return v1

    :cond_2
    :goto_1
    iget-object v0, p0, Lc;->r:[[I

    if-eqz v0, :cond_3

    invoke-virtual {p0, p1}, Lc;->d(I)Z

    :cond_3
    return v4

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method h(II)Z
    .locals 3

    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    invoke-static {v0, p2}, Le;->g(II)I

    move-result p2

    const/high16 v2, 0x100000

    if-gez p2, :cond_0

    neg-int p2, p2

    mul-int p1, p1, v2

    shr-int/lit8 p1, p1, 0xa

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    add-int/2addr v0, p1

    goto :goto_0

    :cond_0
    if-lez p2, :cond_1

    mul-int p1, p1, v2

    shr-int/lit8 p1, p1, 0xa

    invoke-static {p2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    sub-int/2addr v0, p1

    :goto_0
    iget-object p1, p0, Lc;->l:[I

    invoke-static {v0}, Le;->i(I)I

    move-result p2

    aput p2, p1, v1

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method i(II)Lc;
    .locals 1

    iget v0, p0, Lc;->x:I

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    iget v0, p0, Lc;->d:I

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x4

    invoke-static {v0}, Le;->oH(I)Lc;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lc;->a()V

    invoke-virtual {v0, p1, p2}, Lc;->b(II)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lc;->b(Z)V

    const/4 p1, 0x2

    invoke-virtual {v0, p1}, Lc;->f(I)V

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lc;->l(II)Lc;

    move-result-object p1

    return-object p1

    :pswitch_1
    invoke-virtual {p0, p1, p2}, Lc;->k(II)Lc;

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    return-object v0

    :pswitch_data_0
    .packed-switch 0xb
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method i(I)V
    .locals 6

    iget v0, p0, Lc;->w:I

    and-int/lit16 v0, v0, 0x4000

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lc;->h(I)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0}, Lc;->u()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    iget v0, p0, Lc;->x:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    sget-boolean v0, Lc;->M:Z

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lc;->w()V

    sget-object v0, Le;->aF:[I

    sget-object v3, Le;->cC:[[I

    sget v4, Lc;->H:I

    aget-object v3, v3, v4

    aget v3, v3, v2

    aget v0, v0, v3

    if-lez v0, :cond_4

    sget v0, Lc;->H:I

    iget-object v3, p0, Lc;->D:Lc;

    invoke-virtual {p0, v0, v3}, Lc;->b(ILc;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p1, p0, Lc;->D:Lc;

    sput-object p1, Lc;->J:Lc;

    sget p1, Lc;->H:I

    invoke-static {p1}, Le;->ol(I)Z

    move-result p1

    if-nez p1, :cond_3

    sget-object p1, Le;->aF:[I

    sget-object v0, Le;->cC:[[I

    sget v3, Lc;->H:I

    aget-object v0, v0, v3

    aget v0, v0, v2

    aget v2, p1, v0

    sub-int/2addr v2, v1

    aput v2, p1, v0

    :cond_3
    invoke-virtual {p0}, Lc;->w()V

    return-void

    :cond_4
    :goto_0
    invoke-virtual {p0, p1}, Lc;->l(I)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lc;->y()V

    return-void

    :cond_5
    iget v0, p0, Lc;->x:I

    const/4 v3, 0x0

    const/high16 v4, -0x80000000

    const/4 v5, 0x3

    sparse-switch v0, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    iget v0, p0, Lc;->o:I

    invoke-virtual {p0, p1, v0}, Lc;->f(II)V

    invoke-virtual {p0}, Lc;->d()V

    const/16 v0, 0x40

    invoke-virtual {p0, v0, v1}, Lc;->e(II)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_6

    instance-of v0, v0, Lc;

    if-nez v0, :cond_8

    :cond_6
    iput v2, p0, Lc;->o:I

    invoke-virtual {p0, v2}, Lc;->f(I)V

    invoke-virtual {p0, v1}, Lc;->c(Z)V

    iget v0, p0, Lc;->w:I

    const v4, -0x20001

    and-int/2addr v0, v4

    iput v0, p0, Lc;->w:I

    goto :goto_1

    :sswitch_1
    invoke-virtual {p0}, Lc;->v()I

    move-result v0

    if-ne v0, v4, :cond_7

    iput v2, p0, Lc;->o:I

    invoke-virtual {p0, v2}, Lc;->f(I)V

    goto :goto_1

    :cond_7
    iget-object v4, p0, Lc;->l:[I

    aput v0, v4, v5

    goto :goto_1

    :sswitch_2
    invoke-virtual {p0}, Lc;->v()I

    move-result v0

    if-eq v0, v4, :cond_8

    iget-object v4, p0, Lc;->l:[I

    aput v0, v4, v5

    const/high16 v0, 0x280000

    iput v0, p0, Lc;->o:I

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lc;->f(I)V

    iput-object v3, p0, Lc;->D:Lc;

    sput v2, Lc;->N:I

    :cond_8
    :goto_1
    iget v0, p0, Lc;->x:I

    packed-switch v0, :pswitch_data_1

    goto/16 :goto_7

    :pswitch_2
    iget v0, p0, Lc;->o:I

    sget-boolean v4, Le;->i:Z

    if-eqz v4, :cond_9

    const/4 v4, 0x5

    goto :goto_2

    :cond_9
    const/4 v4, 0x1

    :goto_2
    mul-int v0, v0, v4

    invoke-virtual {p0, p1, v0}, Lc;->f(II)V

    invoke-virtual {p0}, Lc;->d()V

    sget-object p1, Lc;->G:Lc;

    if-eqz p1, :cond_a

    goto :goto_3

    :cond_a
    const/4 v1, 0x0

    :goto_3
    sput-object v3, Lc;->G:Lc;

    :goto_4
    sget p1, Le;->dV:I

    if-ge v2, p1, :cond_e

    sget-object p1, Le;->dU:[Lc;

    aget-object p1, p1, v2

    iget v0, p1, Lc;->d:I

    const/16 v3, 0x8

    if-eq v0, v3, :cond_b

    iget v0, p1, Lc;->d:I

    const/16 v3, 0xa

    if-eq v0, v3, :cond_b

    iget v0, p1, Lc;->d:I

    const/16 v3, 0xb

    if-eq v0, v3, :cond_b

    iget v0, p1, Lc;->d:I

    const/16 v3, 0xc

    if-eq v0, v3, :cond_b

    goto :goto_5

    :cond_b
    iget v0, p1, Lc;->w:I

    and-int/2addr v0, v5

    if-eqz v0, :cond_c

    goto :goto_5

    :cond_c
    iget v0, p1, Lc;->h:I

    iget v3, p0, Lc;->h:I

    sub-int/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    const/16 v3, 0x19

    if-ge v0, v3, :cond_d

    iget v0, p1, Lc;->i:I

    iget v4, p0, Lc;->i:I

    sub-int/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    if-ge v0, v3, :cond_d

    sput-object p1, Lc;->G:Lc;

    goto :goto_6

    :cond_d
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_e
    :goto_6
    if-nez v1, :cond_f

    sget-object p1, Lc;->G:Lc;

    if-eqz p1, :cond_f

    const/16 p1, 0x88

    invoke-static {p1}, Le;->pH(I)V

    :cond_f
    :goto_7
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_2
        0x1 -> :sswitch_1
        0x2 -> :sswitch_1
        0x5 -> :sswitch_2
        0x9 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method i(Lc;)V
    .locals 4

    iget v0, p0, Lc;->x:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lc;->w:I

    and-int/lit8 v0, v0, 0x3

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lc;->l:[I

    const/4 v2, 0x0

    aget v0, v0, v2

    iget-object v3, p1, Lc;->l:[I

    aget v2, v3, v2

    sub-int/2addr v0, v2

    iget-object v2, p0, Lc;->l:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    iget-object p1, p1, Lc;->l:[I

    aget p1, p1, v3

    sub-int/2addr v2, p1

    invoke-virtual {p0, v0, v2}, Lc;->d(II)V

    invoke-virtual {p0, v1}, Lc;->f(I)V

    return-void
.end method

.method i()Z
    .locals 1

    iget v0, p0, Lc;->d:I

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    return v0

    :pswitch_0
    const/4 v0, 0x1

    return v0

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method j()V
    .locals 1

    const/high16 v0, -0x80000000

    iput v0, p0, Lc;->j:I

    return-void
.end method

.method j(Lc;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lc;->C:I

    iput-object p1, p0, Lc;->D:Lc;

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lc;->f(I)V

    return-void
.end method

.method j(I)Z
    .locals 3

    iget v0, p0, Lc;->w:I

    and-int/lit16 v0, v0, 0x4000

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    sget-boolean v0, Le;->fg:Z

    if-eqz v0, :cond_1

    return v1

    :cond_1
    packed-switch p1, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    invoke-virtual {p0}, Lc;->p()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lc;->q()V

    goto :goto_0

    :pswitch_2
    sget p1, Lc;->N:I

    add-int/lit8 p1, p1, 0x1

    sput p1, Lc;->N:I

    sget p1, Lc;->H:I

    sget v0, Lc;->N:I

    invoke-static {p1, p0, v0}, Le;->a(ILc;I)Lc;

    move-result-object p1

    iput-object p1, p0, Lc;->D:Lc;

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0}, Lc;->x()V

    goto :goto_0

    :pswitch_4
    const/16 p1, 0x9

    iget v0, p0, Lc;->x:I

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lc;->l:[I

    const/4 v0, 0x3

    invoke-virtual {p0}, Lc;->v()I

    move-result v2

    aput v2, p1, v0

    :cond_2
    :goto_0
    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_4
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method j(II)Z
    .locals 3

    shl-int/lit8 v0, p1, 0x10

    shl-int/lit8 v1, p2, 0x10

    invoke-static {p0, v0, v1}, Le;->a(Lc;II)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0, p1, p2}, Lc;->b(II)V

    invoke-virtual {p0}, Lc;->a()V

    invoke-virtual {p0}, Lc;->d()V

    iget-object p1, p0, Lc;->l:[I

    iget p2, p0, Lc;->h:I

    iget v0, p0, Lc;->i:I

    iget v2, p0, Lc;->B:I

    invoke-static {p2, v0, v2}, Le;->d(III)I

    move-result p2

    const/4 v0, 0x3

    aput p2, p1, v0

    sget p1, Le;->cw:I

    iput p1, p0, Lc;->B:I

    iget-object p1, p0, Lc;->l:[I

    aget p1, p1, v0

    invoke-virtual {p0, p1}, Lc;->I(I)Z

    move-result p1

    if-nez p1, :cond_1

    return v1

    :cond_1
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lc;->b(Z)V

    const/4 p2, 0x2

    invoke-virtual {p0, p2}, Lc;->f(I)V

    return p1
.end method

.method k(II)Lc;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method k()V
    .locals 7

    const/4 v0, 0x0

    iput v0, p0, Lc;->o:I

    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lc;->f(I)V

    iget v2, p0, Lc;->d:I

    const/high16 v3, 0xc0000

    const/4 v4, 0x1

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    :pswitch_1
    iget-object v2, p0, Lc;->l:[I

    aget v2, v2, v0

    sub-int/2addr v2, v3

    iget-object v5, p0, Lc;->l:[I

    aget v5, v5, v4

    const/4 v6, 0x2

    invoke-static {v6, v2, v5}, Lc;->a(III)V

    iget-object v2, p0, Lc;->l:[I

    aget v0, v2, v0

    add-int/2addr v0, v3

    iget-object v2, p0, Lc;->l:[I

    aget v2, v2, v4

    goto :goto_0

    :pswitch_2
    iget-object v2, p0, Lc;->l:[I

    aget v2, v2, v0

    sub-int/2addr v2, v3

    iget-object v5, p0, Lc;->l:[I

    aget v5, v5, v4

    invoke-static {v4, v2, v5}, Lc;->a(III)V

    iget-object v2, p0, Lc;->l:[I

    aget v0, v2, v0

    add-int/2addr v0, v3

    iget-object v2, p0, Lc;->l:[I

    aget v2, v2, v4

    :goto_0
    invoke-static {v1, v0, v2}, Lc;->a(III)V

    goto :goto_1

    :pswitch_3
    iget-object v1, p0, Lc;->l:[I

    aget v1, v1, v0

    iget-object v2, p0, Lc;->l:[I

    aget v2, v2, v4

    invoke-static {v0, v1, v2}, Lc;->a(III)V

    :goto_1
    const/high16 v0, -0x80000000

    iput v0, p0, Lc;->j:I

    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_3
        :pswitch_0
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method k(Lc;)V
    .locals 0

    iput-object p1, p0, Lc;->t:Lc;

    const/high16 p1, 0x140000

    iput p1, p0, Lc;->s:I

    return-void
.end method

.method k(I)Z
    .locals 3

    sget-object v0, Le;->cC:[[I

    aget-object v0, v0, p1

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, -0x1

    if-eq v0, v2, :cond_1

    sget-object v2, Le;->aF:[I

    aget v0, v2, v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sput p1, Lc;->H:I

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v1
.end method

.method l(II)Lc;
    .locals 1

    const/4 v0, 0x6

    invoke-static {v0}, Le;->oH(I)Lc;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lc;->a()V

    invoke-virtual {v0, p1, p2}, Lc;->b(II)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lc;->b(Z)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lc;->f(I)V

    :cond_0
    return-object v0
.end method

.method l()V
    .locals 3

    iget-object v0, p0, Lc;->t:Lc;

    if-eqz v0, :cond_0

    iget v0, p0, Lc;->c:I

    iget-object v1, p0, Lc;->t:Lc;

    iget v1, v1, Lc;->c:I

    invoke-static {v0, v1}, Le;->cc(II)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lc;->t:Lc;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lc;->f(I)V

    iput v0, p0, Lc;->o:I

    const/4 v1, 0x7

    iget v2, p0, Lc;->d:I

    if-eq v1, v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x3

    :goto_0
    iput v0, p0, Lc;->C:I

    return-void
.end method

.method l(Lc;)V
    .locals 4

    iget v0, p0, Lc;->C:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lc;->A:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lc;->l:[I

    const/4 v2, 0x0

    aget v0, v0, v2

    iget-object v3, p1, Lc;->l:[I

    aget v2, v3, v2

    sub-int/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget-object v2, p0, Lc;->l:[I

    aget v2, v2, v1

    iget-object v3, p1, Lc;->l:[I

    aget v1, v3, v1

    sub-int/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/high16 v1, 0x500000

    if-le v0, v1, :cond_2

    return-void

    :cond_2
    iget v0, p1, Lc;->A:I

    iget v1, p0, Lc;->A:I

    if-ne v0, v1, :cond_4

    iget-object v0, p1, Lc;->D:Lc;

    if-nez v0, :cond_3

    return-void

    :cond_3
    iget-object p1, p1, Lc;->D:Lc;

    :cond_4
    invoke-virtual {p0, p1}, Lc;->m(Lc;)V

    return-void
.end method

.method l(I)Z
    .locals 4

    const/4 v0, 0x2

    iget v1, p0, Lc;->x:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v1, :cond_0

    iget v0, p0, Lc;->x:I

    if-ne v2, v0, :cond_1

    :cond_0
    sget-boolean v0, Lc;->K:Z

    if-nez v0, :cond_2

    :cond_1
    sput v3, Lc;->L:I

    return v3

    :cond_2
    sput-boolean v3, Lc;->K:Z

    sget v0, Lc;->L:I

    add-int/2addr v0, p1

    sput v0, Lc;->L:I

    sget p1, Lc;->L:I

    const/16 v0, 0x190

    if-le p1, v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    return v2
.end method

.method m(Lc;)V
    .locals 2

    iget v0, p0, Lc;->C:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lc;->w:I

    and-int/lit8 v0, v0, 0x3

    if-eqz v0, :cond_1

    return-void

    :cond_1
    const/16 v0, 0xa

    iget v1, p0, Lc;->x:I

    if-ne v0, v1, :cond_2

    return-void

    :cond_2
    iget v0, p0, Lc;->A:I

    iget v1, p1, Lc;->A:I

    if-ne v0, v1, :cond_3

    return-void

    :cond_3
    invoke-virtual {p0, p1}, Lc;->j(Lc;)V

    return-void
.end method

.method m(I)Z
    .locals 7

    invoke-virtual {p0, p1}, Lc;->h(I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    iget v0, p0, Lc;->x:I

    const/16 v2, 0x40

    const/4 v3, 0x3

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_1

    :pswitch_0
    const/high16 v0, 0x1e0000

    iput v0, p0, Lc;->o:I

    iget v0, p0, Lc;->o:I

    invoke-virtual {p0, p1, v0}, Lc;->f(II)V

    iget-object p1, p0, Lc;->l:[I

    aget p1, p1, v4

    shr-int/lit8 p1, p1, 0x10

    iget-object v0, p0, Lc;->l:[I

    aget v0, v0, v1

    shr-int/lit8 v0, v0, 0x10

    invoke-virtual {p0, p1, v0, v2, v1}, Lc;->a(IIII)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_1

    goto/16 :goto_0

    :cond_1
    iget-object p1, p0, Lc;->l:[I

    iget-object v0, p0, Lc;->m:[I

    aget v0, v0, v4

    aput v0, p1, v4

    iget-object p1, p0, Lc;->l:[I

    iget-object v0, p0, Lc;->m:[I

    aget v0, v0, v1

    aput v0, p1, v1

    iget-object p1, p0, Lc;->l:[I

    const v0, 0x64880

    invoke-static {v0}, Le;->b(I)I

    move-result v0

    aput v0, p1, v3

    goto :goto_0

    :pswitch_1
    const/high16 v0, 0xa0000

    invoke-static {v0}, Le;->b(I)I

    move-result v5

    add-int/2addr v5, v0

    iput v5, p0, Lc;->o:I

    invoke-virtual {p0}, Lc;->B()V

    invoke-virtual {p0, v1}, Lc;->f(I)V

    :pswitch_2
    iget-object v0, p0, Lc;->l:[I

    aget v0, v0, v3

    iget-object v5, p0, Lc;->l:[I

    iget-object v6, p0, Lc;->n:[I

    aget v6, v6, v3

    aput v6, v5, v3

    iget v5, p0, Lc;->o:I

    invoke-virtual {p0, p1, v5}, Lc;->f(II)V

    iget-object p1, p0, Lc;->l:[I

    aget p1, p1, v4

    iget-object v5, p0, Lc;->n:[I

    aget v5, v5, v4

    add-int/2addr p1, v5

    shr-int/lit8 p1, p1, 0x10

    iget-object v5, p0, Lc;->l:[I

    aget v5, v5, v1

    iget-object v6, p0, Lc;->n:[I

    aget v6, v6, v1

    add-int/2addr v5, v6

    shr-int/lit8 v5, v5, 0x10

    invoke-static {p1, v5}, Le;->cd(II)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lc;->l:[I

    aget p1, p1, v4

    shr-int/lit8 p1, p1, 0x10

    iget-object v5, p0, Lc;->l:[I

    aget v5, v5, v1

    shr-int/lit8 v5, v5, 0x10

    invoke-virtual {p0, p1, v5, v2, v1}, Lc;->a(IIII)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_3

    :cond_2
    iget-object p1, p0, Lc;->l:[I

    iget-object v2, p0, Lc;->m:[I

    aget v2, v2, v4

    aput v2, p1, v4

    iget-object p1, p0, Lc;->l:[I

    iget-object v2, p0, Lc;->m:[I

    aget v2, v2, v1

    aput v2, p1, v1

    iget-object p1, p0, Lc;->l:[I

    aput v0, p1, v3

    invoke-virtual {p0, v4}, Lc;->f(I)V

    :cond_3
    :goto_0
    invoke-virtual {p0}, Lc;->d()V

    :goto_1
    return v4

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method n()V
    .locals 3

    const/4 v0, 0x0

    iput v0, p0, Lc;->A:I

    sget v1, Le;->bM:I

    const/4 v2, 0x4

    if-eq v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-static {v1}, Lc;->e(Z)V

    :goto_1
    sget-object v1, Le;->cC:[[I

    array-length v1, v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Lc;->k(I)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    invoke-virtual {p0}, Lc;->o()V

    return-void
.end method

.method n(I)V
    .locals 0

    invoke-virtual {p0, p1}, Lc;->m(I)Z

    return-void
.end method

.method n(Lc;)V
    .locals 0

    invoke-virtual {p0, p1}, Lc;->l(Lc;)V

    return-void
.end method

.method o()V
    .locals 2

    sget-object v0, Le;->fG:[Z

    const/4 v1, 0x6

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    sget-object v0, Le;->fF:[I

    aget v0, v0, v1

    sput v0, Lc;->H:I

    :cond_0
    return-void
.end method

.method o(I)V
    .locals 1

    iget v0, p0, Lc;->C:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0, p1}, Lc;->s(I)V

    goto :goto_0

    :pswitch_1
    invoke-virtual {p0, p1}, Lc;->r(I)V

    goto :goto_0

    :pswitch_2
    invoke-virtual {p0, p1}, Lc;->q(I)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method o(Lc;)V
    .locals 0

    invoke-virtual {p0, p1}, Lc;->m(Lc;)V

    return-void
.end method

.method p(I)V
    .locals 1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const-string v0, "Can\'t init gangster at: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    iget v0, p0, Lc;->h:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p1

    const-string v0, ", "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object p1

    iget v0, p0, Lc;->i:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Le;->a(Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lc;->b(Z)V

    return-void

    :cond_0
    iput p1, p0, Lc;->A:I

    return-void
.end method

.method p(Lc;)V
    .locals 5

    if-eqz p1, :cond_2

    iget v0, p1, Lc;->d:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_1

    :pswitch_1
    iget-object v0, p1, Lc;->g:[I

    const/4 v1, 0x2

    aget v0, v0, v1

    iget v2, p0, Lc;->o:I

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/high16 v3, 0x3c0000

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v4, 0x0

    invoke-static {v4, v0, v4, v3, v2}, Le;->a(IIIII)I

    move-result v0

    invoke-virtual {p1, v0, p0}, Lc;->a(ILc;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p1, Lc;->z:I

    if-lez v0, :cond_1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lc;->f(I)V

    const/high16 v0, -0x80000000

    iput v0, p1, Lc;->j:I

    goto :goto_0

    :cond_1
    iget v0, p1, Lc;->h:I

    iget p1, p1, Lc;->i:I

    const/16 v2, 0xa

    const/4 v3, 0x0

    invoke-static {v1, v0, p1, v2, v3}, Le;->a(IIIILc;)I

    const/16 p1, 0x1f4

    iput p1, p0, Lc;->Y:I

    :goto_0
    return-void

    :cond_2
    :goto_1
    iget v0, p0, Lc;->d:I

    packed-switch v0, :pswitch_data_1

    :pswitch_2
    goto :goto_2

    :pswitch_3
    invoke-virtual {p0, p1}, Lc;->t(Lc;)V

    goto :goto_2

    :pswitch_4
    invoke-virtual {p0, p1}, Lc;->q(Lc;)V

    :goto_2
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x9
        :pswitch_4
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method p()Z
    .locals 2

    sget-object v0, Lc;->G:Lc;

    if-eqz v0, :cond_0

    iget v0, p0, Lc;->x:I

    const/16 v1, 0x8

    if-eq v0, v1, :cond_0

    iget v0, p0, Lc;->x:I

    const/16 v1, 0x9

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method q()V
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lc;->d(Z)V

    return-void
.end method

.method q(I)V
    .locals 4

    iget-object v0, p0, Lc;->t:Lc;

    const/4 v1, 0x3

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1}, Lc;->h(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc;->t:Lc;

    iget v2, p0, Lc;->s:I

    invoke-virtual {p0, p1, v0, v2}, Lc;->a(ILc;I)Z

    goto :goto_0

    :cond_1
    iget v0, p0, Lc;->C:I

    if-eq v1, v0, :cond_2

    invoke-virtual {p0, p1}, Lc;->m(I)Z

    move-result p1

    if-eqz p1, :cond_2

    return-void

    :cond_2
    :goto_0
    invoke-virtual {p0}, Lc;->E()Lc;

    move-result-object p1

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget v0, p1, Lc;->w:I

    and-int/2addr v0, v1

    if-eqz v0, :cond_4

    return-void

    :cond_4
    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iget-object v2, p1, Lc;->l:[I

    aget v1, v2, v1

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    iget-object v1, p0, Lc;->l:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    iget-object v3, p1, Lc;->l:[I

    aget v2, v3, v2

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/high16 v1, 0x500000

    if-le v0, v1, :cond_5

    return-void

    :cond_5
    invoke-virtual {p0, p1}, Lc;->j(Lc;)V

    return-void
.end method

.method q(Lc;)V
    .locals 6

    const/high16 v0, 0x10000

    const/4 v1, 0x1

    const/4 v2, 0x3

    if-eqz p1, :cond_1

    sget-boolean v3, Lc;->af:Z

    if-nez v3, :cond_2

    sget-object v3, Le;->t:[I

    iget-object v4, p0, Lc;->l:[I

    iget-object v5, p1, Lc;->l:[I

    invoke-static {v3, v4, v5}, Le;->a([I[I[I)V

    sget-object v3, Le;->u:[I

    iget-object v4, p0, Lc;->l:[I

    aget v4, v4, v2

    invoke-static {v3, v4, v0}, Le;->a([III)V

    sget-object v3, Le;->t:[I

    sget-object v4, Le;->u:[I

    invoke-static {v3, v4}, Le;->b([I[I)I

    move-result v3

    if-gez v3, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    sput-boolean v1, Lc;->af:Z

    :cond_2
    if-nez p1, :cond_3

    iget-object p1, p0, Lc;->l:[I

    iget-object v0, p0, Lc;->m:[I

    aget v0, v0, v2

    aput v0, p1, v2

    return-void

    :cond_3
    iget v1, p1, Lc;->d:I

    packed-switch v1, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget v1, p0, Lc;->o:I

    if-lez v1, :cond_4

    sget v1, Lc;->ag:I

    if-nez v1, :cond_4

    const/16 v1, 0x3e8

    sput v1, Lc;->ag:I

    iget v1, p0, Lc;->o:I

    invoke-static {v1, v0}, Le;->c(II)I

    move-result v0

    shr-int/lit8 v0, v0, 0x10

    invoke-virtual {p1, v0, p0}, Lc;->a(ILc;)Z

    :cond_4
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method r(I)V
    .locals 4

    invoke-virtual {p0, p1}, Lc;->h(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc;->D:Lc;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc;->D:Lc;

    iget v0, v0, Lc;->w:I

    and-int/lit8 v0, v0, 0x3

    if-eqz v0, :cond_1

    goto :goto_2

    :cond_1
    iget v0, p0, Lc;->d:I

    const/4 v2, 0x4

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    iget v0, p0, Lc;->A:I

    invoke-static {v0}, Le;->I(I)I

    move-result v0

    packed-switch v0, :pswitch_data_1

    goto :goto_1

    :pswitch_1
    const/16 v0, 0xd

    goto :goto_0

    :pswitch_2
    iput v2, p0, Lc;->P:I

    goto :goto_1

    :pswitch_3
    const/16 v0, 0x10

    :goto_0
    iput v0, p0, Lc;->P:I

    goto :goto_1

    :pswitch_4
    iget v0, p0, Lc;->A:I

    invoke-static {v0}, Le;->I(I)I

    move-result v0

    packed-switch v0, :pswitch_data_2

    goto :goto_1

    :pswitch_5
    const/4 v0, 0x6

    goto :goto_0

    :pswitch_6
    const/4 v0, 0x2

    goto :goto_0

    :pswitch_7
    iput v1, p0, Lc;->P:I

    :goto_1
    iget-object v0, p0, Lc;->D:Lc;

    sget-object v1, Le;->cC:[[I

    iget v3, p0, Lc;->P:I

    aget-object v1, v1, v3

    aget v1, v1, v2

    invoke-virtual {p0, p1, v0, v1}, Lc;->a(ILc;I)Z

    move-result p1

    if-eqz p1, :cond_2

    iget p1, p0, Lc;->P:I

    iget-object v0, p0, Lc;->D:Lc;

    invoke-virtual {p0, p1, v0}, Lc;->b(ILc;)Z

    :cond_2
    return-void

    :cond_3
    :goto_2
    iput v1, p0, Lc;->C:I

    const/4 p1, 0x0

    iput-object p1, p0, Lc;->D:Lc;

    invoke-virtual {p0, v1}, Lc;->f(I)V

    return-void

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_4
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_1
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_2
        :pswitch_2
        :pswitch_5
    .end packed-switch
.end method

.method r(Lc;)V
    .locals 2

    iget v0, p0, Lc;->w:I

    const/high16 v1, 0x10000

    or-int/2addr v0, v1

    iput v0, p0, Lc;->w:I

    const/4 v0, 0x2

    iput v0, p0, Lc;->C:I

    iput-object p1, p0, Lc;->D:Lc;

    invoke-virtual {p0, v0}, Lc;->f(I)V

    iget-object p1, p0, Lc;->D:Lc;

    invoke-virtual {p1}, Lc;->I()V

    return-void
.end method

.method r()Z
    .locals 5

    invoke-virtual {p0}, Lc;->s()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    sget-boolean v0, Le;->ee:Z

    if-eqz v0, :cond_1

    return v1

    :cond_1
    const/4 v0, 0x0

    :goto_0
    sget v2, Le;->dV:I

    if-ge v0, v2, :cond_4

    sget-object v2, Le;->dU:[Lc;

    aget-object v2, v2, v0

    iget v3, v2, Lc;->e:I

    const/16 v4, 0x19

    if-eq v3, v4, :cond_2

    iget v3, v2, Lc;->e:I

    const/16 v4, 0x28

    if-eq v3, v4, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v2}, Lc;->aa()Z

    move-result v2

    if-nez v2, :cond_3

    return v1

    :cond_3
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    const/4 v0, 0x1

    return v0
.end method

.method s(I)V
    .locals 1

    iget v0, p0, Lc;->x:I

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    const/high16 v0, 0x1e0000

    goto :goto_0

    :pswitch_1
    const/high16 v0, 0x140000

    goto :goto_0

    :pswitch_2
    const/4 v0, 0x0

    :goto_0
    iput v0, p0, Lc;->o:I

    :goto_1
    invoke-virtual {p0, p1}, Lc;->h(I)Z

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method s(Lc;)V
    .locals 2

    iget v0, p0, Lc;->x:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    iget v0, p0, Lc;->x:I

    if-eqz v0, :cond_1

    iget v0, p0, Lc;->C:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    iget v0, p0, Lc;->C:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v0, 0x320000

    invoke-virtual {p0, p1, v0}, Lc;->b(Lc;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method s()Z
    .locals 2

    iget v0, p0, Lc;->x:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method t()V
    .locals 4

    sget-object v0, Lc;->G:Lc;

    if-eqz v0, :cond_2

    sget-object v0, Lc;->G:Lc;

    sget-object v1, Le;->dX:Lc;

    sget-object v2, Lc;->a:[I

    invoke-virtual {v0, v1, v2}, Lc;->a(Lc;[I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lc;->a:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    sget-object v2, Lc;->a:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    invoke-virtual {p0, v0, v2}, Lc;->b(II)V

    invoke-virtual {p0, v1}, Lc;->f(I)V

    sget-object v0, Lc;->G:Lc;

    invoke-static {v0, p0}, Le;->c(Lc;Lc;)V

    const/4 v0, 0x5

    sget v2, Le;->dY:I

    if-ne v0, v2, :cond_1

    invoke-static {v1}, Le;->av(Z)V

    :cond_1
    sget-object v0, Lc;->G:Lc;

    invoke-virtual {v0}, Lc;->O()V

    sget-object v0, Lc;->G:Lc;

    iget v1, v0, Lc;->w:I

    const v2, -0x40001

    and-int/2addr v1, v2

    iput v1, v0, Lc;->w:I

    sget-object v0, Lc;->G:Lc;

    iget v0, v0, Lc;->c:I

    const/4 v1, 0x0

    sput-object v1, Lc;->G:Lc;

    invoke-virtual {p0, v3}, Lc;->b(Z)V

    invoke-static {v0}, Le;->od(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method t(I)V
    .locals 0

    invoke-virtual {p0, p1}, Lc;->o(I)V

    return-void
.end method

.method t(Lc;)V
    .locals 1

    iget-object v0, p0, Lc;->D:Lc;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc;->D:Lc;

    if-eq p1, v0, :cond_1

    return-void

    :cond_1
    const/4 p1, 0x0

    iput p1, p0, Lc;->o:I

    return-void
.end method

.method u(I)V
    .locals 0

    invoke-virtual {p0, p1}, Lc;->o(I)V

    return-void
.end method

.method u(Lc;)V
    .locals 3

    iget v0, p0, Lc;->x:I

    if-eqz v0, :cond_2

    iget v0, p0, Lc;->z:I

    mul-int/lit8 v0, v0, 0x64

    iget-object v1, p0, Lc;->g:[I

    const/4 v2, 0x2

    aget v1, v1, v2

    div-int/2addr v0, v1

    const/16 v1, 0x32

    if-le v1, v0, :cond_2

    invoke-virtual {p0}, Lc;->K()Lc;

    move-result-object p1

    sget-object v0, Lc;->a:[I

    invoke-virtual {p0, p1, v0}, Lc;->a(Lc;[I)Z

    move-result p1

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    sget-object p1, Lc;->a:[I

    aget p1, p1, v0

    sget-object v1, Lc;->a:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    invoke-virtual {p0, p1, v1}, Lc;->i(II)Lc;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    iget-object v1, p0, Lc;->D:Lc;

    invoke-virtual {p1, v1}, Lc;->j(Lc;)V

    :cond_1
    invoke-virtual {p0, v0}, Lc;->f(I)V

    goto :goto_1

    :cond_2
    invoke-virtual {p0, p1}, Lc;->s(Lc;)V

    :goto_1
    return-void
.end method

.method u()Z
    .locals 2

    sget-boolean v0, Le;->fg:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    sget-object v0, Le;->j:[Z

    const/4 v1, 0x4

    aget-boolean v0, v0, v1

    return v0
.end method

.method v()I
    .locals 4

    sget-boolean v0, Le;->fg:Z

    const/high16 v1, -0x80000000

    if-eqz v0, :cond_0

    return v1

    :cond_0
    sget-object v0, Le;->j:[Z

    const/4 v2, 0x1

    aget-boolean v0, v0, v2

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    sget-object v0, Le;->j:[Z

    const/4 v3, 0x2

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_2

    const v1, 0x19220

    goto :goto_0

    :cond_2
    sget-object v0, Le;->j:[Z

    const/4 v3, 0x3

    aget-boolean v0, v0, v3

    if-eqz v0, :cond_3

    const v1, 0x32440

    goto :goto_0

    :cond_3
    sget-object v0, Le;->j:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_4

    const v1, 0x4b660

    :cond_4
    :goto_0
    return v1
.end method

.method v(I)V
    .locals 1

    invoke-virtual {p0, p1}, Lc;->w(I)V

    iget v0, p0, Lc;->x:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    const/4 v0, 0x0

    iput v0, p0, Lc;->p:I

    :goto_0
    iget-object v0, p0, Lc;->r:[[I

    if-eqz v0, :cond_1

    iget v0, p0, Lc;->w:I

    and-int/lit16 v0, v0, 0x4000

    if-nez v0, :cond_0

    invoke-virtual {p0, p1}, Lc;->y(I)Z

    :cond_0
    invoke-virtual {p0, p1}, Lc;->d(I)Z

    goto :goto_1

    :cond_1
    invoke-virtual {p0, p1}, Lc;->x(I)V

    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method w()V
    .locals 2

    iget-object v0, p0, Lc;->D:Lc;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc;->D:Lc;

    iget v0, v0, Lc;->w:I

    and-int/lit8 v0, v0, 0x3

    if-nez v0, :cond_0

    iget-object v0, p0, Lc;->D:Lc;

    iget v0, v0, Lc;->h:I

    iget-object v1, p0, Lc;->D:Lc;

    iget v1, v1, Lc;->i:I

    invoke-static {v0, v1}, Le;->cm(II)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    sput v0, Lc;->N:I

    sget v0, Lc;->H:I

    sget v1, Lc;->N:I

    invoke-static {v0, p0, v1}, Le;->a(ILc;I)Lc;

    move-result-object v0

    iput-object v0, p0, Lc;->D:Lc;

    return-void
.end method

.method w(I)V
    .locals 2

    iget-object p1, p0, Lc;->m:[I

    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    aput v0, p1, v1

    iget-object p1, p0, Lc;->m:[I

    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    aput v0, p1, v1

    iget-object p1, p0, Lc;->m:[I

    iget-object v0, p0, Lc;->l:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    aput v0, p1, v1

    return-void
.end method

.method x()V
    .locals 3

    const/4 v0, 0x1

    :goto_0
    sget-object v1, Le;->cC:[[I

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget v1, Lc;->H:I

    add-int/2addr v1, v0

    sget-object v2, Le;->cC:[[I

    array-length v2, v2

    rem-int/2addr v1, v2

    invoke-virtual {p0, v1}, Lc;->k(I)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method x(I)V
    .locals 6

    invoke-virtual {p0, p1}, Lc;->y(I)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0, p1}, Lc;->z(I)I

    move-result v0

    iget v1, p0, Lc;->o:I

    mul-int v1, v1, p1

    shr-int/lit8 v1, v1, 0xa

    iget-object v2, p0, Lc;->l:[I

    const/4 v3, 0x0

    aget v4, v2, v3

    invoke-static {v0}, Le;->g(I)I

    move-result v5

    invoke-static {v1, v5}, Le;->c(II)I

    move-result v5

    add-int/2addr v4, v5

    aput v4, v2, v3

    iget-object v2, p0, Lc;->l:[I

    const/4 v3, 0x1

    aget v4, v2, v3

    invoke-static {v0}, Le;->f(I)I

    move-result v0

    invoke-static {v1, v0}, Le;->c(II)I

    move-result v0

    add-int/2addr v4, v0

    aput v4, v2, v3

    invoke-virtual {p0}, Lc;->d()V

    invoke-virtual {p0, p1}, Lc;->A(I)V

    return-void
.end method

.method y()V
    .locals 2

    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lc;->f(I)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lc;->c(Z)V

    const/high16 v0, 0x3c0000

    iput v0, p0, Lc;->o:I

    iget v0, p0, Lc;->w:I

    const/high16 v1, 0x20000

    or-int/2addr v0, v1

    iput v0, p0, Lc;->w:I

    const v0, 0x7fffffff

    iput v0, p0, Lc;->j:I

    sget-object v0, Le;->fc:Lc;

    if-eqz v0, :cond_0

    invoke-static {}, Le;->iP()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, -0x1

    invoke-static {v0}, Le;->ph(I)V

    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lc;->G:Lc;

    return-void
.end method

.method y(I)Z
    .locals 3

    iget v0, p0, Lc;->o:I

    iget v1, p0, Lc;->p:I

    if-le v0, v1, :cond_0

    iget v0, p0, Lc;->p:I

    iget v1, p0, Lc;->o:I

    const/high16 v2, 0xc80000

    mul-int p1, p1, v2

    shr-int/lit8 p1, p1, 0xa

    sub-int/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_0
    iput p1, p0, Lc;->o:I

    goto :goto_1

    :cond_0
    iget v0, p0, Lc;->o:I

    iget v1, p0, Lc;->p:I

    if-ge v0, v1, :cond_1

    iget-boolean v0, p0, Lc;->Q:Z

    if-nez v0, :cond_1

    iget v0, p0, Lc;->p:I

    iget v1, p0, Lc;->o:I

    const/high16 v2, 0x640000

    mul-int p1, p1, v2

    shr-int/lit8 p1, p1, 0xa

    add-int/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result p1

    goto :goto_0

    :cond_1
    :goto_1
    iget p1, p0, Lc;->o:I

    if-eqz p1, :cond_2

    const/4 p1, 0x1

    goto :goto_2

    :cond_2
    const/4 p1, 0x0

    :goto_2
    return p1
.end method

.method z(I)I
    .locals 8

    iget-boolean v0, p0, Lc;->Q:Z

    const/4 v1, 0x3

    if-nez v0, :cond_0

    iget v0, p0, Lc;->o:I

    const/high16 v2, 0x780000

    if-ge v0, v2, :cond_0

    iget-object p1, p0, Lc;->l:[I

    aget p1, p1, v1

    return p1

    :cond_0
    iget-object v0, p0, Lc;->l:[I

    aget v0, v0, v1

    iget-object v2, p0, Lc;->m:[I

    aget v2, v2, v1

    invoke-static {v0, v2}, Le;->g(II)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v2

    shl-int/lit8 v2, v2, 0xa

    div-int/2addr v2, p1

    const v3, 0x8000

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-lt v2, v3, :cond_2

    iget v2, p0, Lc;->R:I

    mul-int v2, v2, v0

    if-lez v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v2, 0x1

    :goto_1
    if-nez v2, :cond_3

    iput-boolean v5, p0, Lc;->S:Z

    goto/16 :goto_6

    :cond_3
    sget-object v3, Lc;->G:Lc;

    if-ne p0, v3, :cond_4

    sget-boolean v3, Le;->h:Z

    if-nez v3, :cond_5

    :cond_4
    iget v3, p0, Lc;->T:I

    if-eqz v3, :cond_5

    const/4 v3, 0x1

    goto :goto_2

    :cond_5
    const/4 v3, 0x0

    :goto_2
    iput-boolean v3, p0, Lc;->S:Z

    iget-boolean v3, p0, Lc;->S:Z

    if-eqz v3, :cond_7

    iget v0, p0, Lc;->o:I

    const/16 v2, 0x28f

    invoke-static {v0, v2}, Le;->c(II)I

    move-result v0

    const/high16 v2, 0x20000

    add-int/2addr v0, v2

    iget v2, p0, Lc;->T:I

    iget v3, p0, Lc;->T:I

    if-lez v2, :cond_6

    mul-int v0, v0, p1

    shr-int/lit8 v0, v0, 0xa

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    goto :goto_3

    :cond_6
    neg-int v0, v0

    mul-int v0, v0, p1

    shr-int/lit8 v0, v0, 0xa

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    :goto_3
    iget-object v2, p0, Lc;->l:[I

    iget-object v3, p0, Lc;->m:[I

    aget v3, v3, v1

    add-int/2addr v3, v0

    const v6, 0x64880

    invoke-static {v3, v6}, Le;->b(II)I

    move-result v3

    aput v3, v2, v1

    iget v2, p0, Lc;->T:I

    sub-int/2addr v2, v0

    iput v2, p0, Lc;->T:I

    const/4 v2, 0x0

    goto :goto_6

    :cond_7
    iget v3, p0, Lc;->R:I

    iget v6, p0, Lc;->R:I

    const v7, 0x323d7

    if-lez v3, :cond_8

    mul-int v7, v7, p1

    shr-int/lit8 v3, v7, 0xa

    sub-int/2addr v6, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    :goto_4
    iput v3, p0, Lc;->R:I

    goto :goto_5

    :cond_8
    if-gez v6, :cond_9

    iget v3, p0, Lc;->R:I

    mul-int v7, v7, p1

    shr-int/lit8 v6, v7, 0xa

    add-int/2addr v3, v6

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    goto :goto_4

    :cond_9
    :goto_5
    iget v3, p0, Lc;->R:I

    if-nez v3, :cond_a

    iput-boolean v5, p0, Lc;->Q:Z

    iget-object p1, p0, Lc;->l:[I

    aget p1, p1, v1

    return p1

    :cond_a
    :goto_6
    if-nez v2, :cond_c

    iget v2, p0, Lc;->R:I

    if-lez v0, :cond_b

    shr-int/2addr v0, v4

    sub-int/2addr v2, v0

    const v0, -0x191eb

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    goto :goto_7

    :cond_b
    shr-int/2addr v0, v4

    sub-int/2addr v2, v0

    const v0, 0x191eb

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    :goto_7
    iput v0, p0, Lc;->R:I

    iget-boolean v0, p0, Lc;->S:Z

    if-nez v0, :cond_c

    iget v0, p0, Lc;->R:I

    shr-int/2addr v0, v4

    neg-int v0, v0

    iput v0, p0, Lc;->T:I

    :cond_c
    iget-boolean v0, p0, Lc;->Q:Z

    if-eqz v0, :cond_d

    iget v0, p0, Lc;->o:I

    const/high16 v2, 0x460000

    mul-int p1, p1, v2

    shr-int/lit8 p1, p1, 0xa

    sub-int/2addr v0, p1

    iput v0, p0, Lc;->o:I

    iget p1, p0, Lc;->o:I

    if-gtz p1, :cond_f

    iput-boolean v5, p0, Lc;->Q:Z

    iput v5, p0, Lc;->R:I

    iput v5, p0, Lc;->T:I

    goto :goto_9

    :cond_d
    iget p1, p0, Lc;->R:I

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result p1

    const/16 v0, 0x428f

    if-le p1, v0, :cond_e

    goto :goto_8

    :cond_e
    const/4 v4, 0x0

    :goto_8
    iput-boolean v4, p0, Lc;->Q:Z

    :cond_f
    :goto_9
    iget-object p1, p0, Lc;->l:[I

    aget p1, p1, v1

    iget v0, p0, Lc;->R:I

    add-int/2addr p1, v0

    return p1
.end method

.method z()V
    .locals 2

    invoke-virtual {p0}, Lc;->k()V

    const/4 v0, 0x0

    sput v0, Lc;->H:I

    invoke-static {}, Le;->n()V

    sget-object v0, Le;->Q:[Ljava/lang/String;

    const/16 v1, 0x8c

    aget-object v0, v0, v1

    invoke-static {v0}, Le;->d(Ljava/lang/String;)V

    const/16 v0, 0x1f4

    invoke-static {v0}, Le;->C(I)V

    return-void
.end method
