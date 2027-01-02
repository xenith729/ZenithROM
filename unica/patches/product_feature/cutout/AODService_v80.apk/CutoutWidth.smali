.class public final Laod/CutoutWidth;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Ljava/lang/Runnable;

.field public final view:Landroid/view/View;

.method public constructor <init>(Landroid/view/View;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Laod/CutoutWidth;->view:Landroid/view/View;
    return-void
.end method

.method public static install(Landroid/view/View;)V
    .locals 2
    const v0, 0x7d0a029d
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    if-eqz v0, :end
    new-instance v1, Laod/CutoutWidth;
    invoke-direct {v1, v0}, Laod/CutoutWidth;-><init>(Landroid/view/View;)V
    invoke-virtual {v0, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V
    :end
    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0
    invoke-virtual {p1, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    return-void
.end method

.method public run()V
    .locals 5
    iget-object v4, p0, Laod/CutoutWidth;->view:Landroid/view/View;
    invoke-virtual {v4}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;
    move-result-object v0
    if-eqz v0, :end
    invoke-virtual {v0}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;
    move-result-object v0
    if-eqz v0, :end
    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getBoundingRectTop()Landroid/graphics/Rect;
    move-result-object v0
    iget v0, v0, Landroid/graphics/Rect;->left:I

    invoke-virtual {v4}, Landroid/view/View;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
    move-result-object v1
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    div-int/lit8 v3, v2, 0x2
    if-le v0, v3, :end

    sub-int/2addr v2, v0
    const/high16 v0, 0x420c0000    # 35.0f
    mul-float/2addr v0, v1
    float-to-int v0, v0
    add-int/2addr v2, v0

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
    if-eq v1, v2, :end
    iput v2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I
    invoke-virtual {v4, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
    :end
    return-void
.end method