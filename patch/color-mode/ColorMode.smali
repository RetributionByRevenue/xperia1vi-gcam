.class public final Lcom/ColorMode;
.super Ljava/lang/Object;
.source "ColorMode.java"

# Color mode shown in the options menu. Stored in "color_mode_key":
#   0 = Rich    (uses the lens's Color Transform setting)
#   1 = Natural (the camera's own per-frame color matrix)
#   2 = Vivid   (the same matrix with more saturation; greys stay neutral)

# static fields
.field public static unused:I


# direct methods
# Options menu row, shared by the photo, portrait and night modes.
.method public static row(Lhic;)Lhia;
    .locals 12

    new-instance v1, Lhib;

    sget-object v5, Lhid;->gawb_off:Lhid;

    const v6, 0x7f0801ed

    const v7, 0x7f13053b

    const v8, 0x7f13053c

    invoke-direct {v1, v5, v6, v7, v8}, Lhib;-><init>(Lhid;III)V

    new-instance v2, Lhib;

    sget-object v5, Lhid;->gawb_on:Lhid;

    const v6, 0x7f08042d

    const v7, 0x7f13053d

    const v8, 0x7f13053e

    invoke-direct {v2, v5, v6, v7, v8}, Lhib;-><init>(Lhid;III)V

    new-instance v3, Lhib;

    sget-object v5, Lhid;->sessionB:Lhid;

    const v6, 0x7f0802b1

    const v7, 0x7f13053f

    const v8, 0x7f130540

    invoke-direct {v3, v5, v6, v7, v8}, Lhib;-><init>(Lhid;III)V

    invoke-static {v1, v2, v3}, Lqbh;->h(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lqbh;

    move-result-object v11

    sget-object v4, Lhid;->gawb_off:Lhid;

    const v5, 0x7f0801ed

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    sget-object v6, Lhid;->gawb_on:Lhid;

    const v7, 0x7f08042d

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    sget-object v8, Lhid;->sessionB:Lhid;

    const v9, 0x7f0802b1

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static/range {v4 .. v9}, Lqbm;->n(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lqbm;

    move-result-object v1

    const v2, 0x7f130539

    const v3, 0x7f13053a

    invoke-static {p0, v1, v2, v3, v11}, Lhia;->a(Lhic;Lqbm;IILqbh;)Lhia;

    move-result-object v0

    return-object v0
.end method

# Maps the row's choices to the stored values.
.method public static map()Lqaw;
    .locals 6

    sget-object v0, Lhid;->gawb_off:Lhid;

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v2, Lhid;->gawb_on:Lhid;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    sget-object v4, Lhid;->sessionB:Lhid;

    const/4 v5, 0x2

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static/range {v0 .. v5}, Lqaw;->b(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lqaw;

    move-result-object v0

    return-object v0
.end method

# Replaces the shot's color matrix for Natural and Vivid. Rich is left as is.
.method public static apply(Lcom/google/googlex/gcam/AwbInfo;Lnxj;)V
    .locals 4

    :try_start_0
    const-string v0, "color_mode_key"

    invoke-static {v0}, Lcom/FixBSG;->MenuValue(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Landroid/hardware/camera2/CaptureResult;->COLOR_CORRECTION_TRANSFORM:Landroid/hardware/camera2/CaptureResult$Key;

    invoke-interface {p1, v1}, Lnxf;->b(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/hardware/camera2/params/ColorSpaceTransform;

    if-eqz v1, :cond_0

    invoke-static {v1}, Lqyv;->u(Landroid/hardware/camera2/params/ColorSpaceTransform;)[F

    move-result-object v1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    const v2, 0x3fb33333    # 1.4f

    invoke-static {v1, v2}, Lcom/ColorMode;->saturate([FF)[F

    move-result-object v1

    :cond_1
    iget-wide v2, p0, Lcom/google/googlex/gcam/AwbInfo;->a:J

    invoke-static {v2, v3, p0, v1}, Lcom/google/googlex/gcam/GcamModuleJNI;->AwbInfo_rgb2rgb_set(JLcom/google/googlex/gcam/AwbInfo;[F)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    return-void
.end method

# Row-major 3x3: out = s * m + (1 - s) * luma(m), so equal R, G and B stay equal.
.method private static saturate([FF)[F
    .locals 9

    const/16 v0, 0x9

    new-array v0, v0, [F

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p1

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_0

    add-int/lit8 v4, v2, 0x3

    add-int/lit8 v5, v2, 0x6

    aget v6, p0, v2

    const v3, 0x3e59b3d0    # 0.2126f

    mul-float/2addr v6, v3

    aget v7, p0, v4

    const v3, 0x3f371759    # 0.7152f

    mul-float/2addr v7, v3

    add-float/2addr v6, v7

    aget v7, p0, v5

    const v3, 0x3d93dd98    # 0.0722f

    mul-float/2addr v7, v3

    add-float/2addr v6, v7

    mul-float/2addr v6, v1

    aget v7, p0, v2

    mul-float/2addr v7, p1

    add-float/2addr v7, v6

    aput v7, v0, v2

    aget v7, p0, v4

    mul-float/2addr v7, p1

    add-float/2addr v7, v6

    aput v7, v0, v4

    aget v7, p0, v5

    mul-float/2addr v7, p1

    add-float/2addr v7, v6

    aput v7, v0, v5

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method
