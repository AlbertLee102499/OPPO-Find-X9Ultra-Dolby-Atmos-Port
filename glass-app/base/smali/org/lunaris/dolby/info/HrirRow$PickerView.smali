.class final Lorg/lunaris/dolby/info/HrirRow$PickerView;
.super Landroid/widget/LinearLayout;
.source "HrirRow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/HrirRow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PickerView"
.end annotation


# instance fields
.field private final btns:[Landroid/widget/TextView;

.field private final descView:Landroid/widget/TextView;

.field private final dp:F

.field private final track:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 14

    .line 132
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x4

    .line 129
    new-array v1, v0, [Landroid/widget/TextView;

    iput-object v1, p0, Lorg/lunaris/dolby/info/HrirRow$PickerView;->btns:[Landroid/widget/TextView;

    .line 133
    invoke-virtual {p0}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iput v1, p0, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp:F

    const/4 v1, 0x1

    .line 134
    invoke-virtual {p0, v1}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->setOrientation(I)V

    .line 135
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x40000000    # 2.0f

    .line 137
    invoke-direct {p0, v2}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp(F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {p0, v6}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp(F)I

    move-result v7

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp(F)I

    move-result v2

    invoke-direct {p0, v6}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp(F)I

    move-result v8

    invoke-virtual {p0, v5, v7, v2, v8}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->setPadding(IIII)V

    .line 139
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lorg/lunaris/dolby/info/HrirRow$PickerView;->descView:Landroid/widget/TextView;

    const/high16 v5, 0x41480000    # 12.5f

    .line 140
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v7, 0x41200000    # 10.0f

    .line 141
    invoke-direct {p0, v7}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp(F)I

    move-result v7

    const/4 v8, 0x0

    invoke-virtual {v2, v8, v8, v8, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 142
    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->addView(Landroid/view/View;)V

    .line 144
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lorg/lunaris/dolby/info/HrirRow$PickerView;->track:Landroid/widget/LinearLayout;

    .line 145
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 146
    invoke-direct {p0, v6}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp(F)I

    move-result v7

    invoke-direct {p0, v6}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp(F)I

    move-result v9

    invoke-direct {p0, v6}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp(F)I

    move-result v10

    invoke-direct {p0, v6}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp(F)I

    move-result v11

    invoke-virtual {v2, v7, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 147
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->addView(Landroid/view/View;)V

    move v2, v8

    :goto_7b
    if-ge v2, v0, :cond_ba

    .line 153
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 154
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42180000    # 38.0f

    invoke-direct {p0, v7}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp(F)I

    move-result v7

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v4, v8, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v2, :cond_98

    .line 155
    invoke-direct {p0, v6}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp(F)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 156
    :cond_98
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x11

    .line 157
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 158
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 159
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 160
    new-instance v4, Lorg/lunaris/dolby/info/HrirRow$PickerView$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2}, Lorg/lunaris/dolby/info/HrirRow$PickerView$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 164
    iget-object v4, p0, Lorg/lunaris/dolby/info/HrirRow$PickerView;->btns:[Landroid/widget/TextView;

    aput-object v3, v4, v2

    .line 165
    iget-object v4, p0, Lorg/lunaris/dolby/info/HrirRow$PickerView;->track:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_7b

    :cond_ba
    return-void
.end method

.method private dp(F)I
    .registers 2

    .line 170
    iget p0, p0, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$new$0(ILandroid/view/View;)V
    .registers 3

    const/4 v0, 0x6

    .line 161
    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 162
    invoke-static {p0}, Lorg/lunaris/dolby/info/HrirRow;->-$$Nest$smselect(I)V

    return-void
.end method


# virtual methods
.method update(IIIZZIIII)V
    .registers 15

    .line 175
    iget-object v0, p0, Lorg/lunaris/dolby/info/HrirRow$PickerView;->descView:Landroid/widget/TextView;

    invoke-static {p1, p2, p3, p4, p5}, Lorg/lunaris/dolby/info/HrirRow;->desc(IIIZZ)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 176
    iget-object p2, p0, Lorg/lunaris/dolby/info/HrirRow$PickerView;->descView:Landroid/widget/TextView;

    invoke-virtual {p2, p9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 178
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 179
    invoke-virtual {p2, p6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p3, 0x41800000    # 16.0f

    .line 180
    invoke-direct {p0, p3}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp(F)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 181
    iget-object p3, p0, Lorg/lunaris/dolby/info/HrirRow$PickerView;->track:Landroid/widget/LinearLayout;

    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 183
    const-string p2, "FABIAN"

    const/4 p3, 0x3

    const-string p4, "KEMAR"

    const/4 p6, 0x2

    const-string v0, "KU100"

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p5, :cond_3f

    .line 184
    new-array p5, v1, [Ljava/lang/String;

    const-string v4, "\u539f\u5382"

    aput-object v4, p5, v3

    aput-object v0, p5, v2

    aput-object p4, p5, p6

    aput-object p2, p5, p3

    goto :goto_4b

    .line 185
    :cond_3f
    new-array p5, v1, [Ljava/lang/String;

    const-string v4, "Stock"

    aput-object v4, p5, v3

    aput-object v0, p5, v2

    aput-object p4, p5, p6

    aput-object p2, p5, p3

    :goto_4b
    move p2, v3

    :goto_4c
    if-ge p2, v1, :cond_8d

    if-ne p2, p1, :cond_52

    move p3, v2

    goto :goto_53

    :cond_52
    move p3, v3

    .line 188
    :goto_53
    iget-object p4, p0, Lorg/lunaris/dolby/info/HrirRow$PickerView;->btns:[Landroid/widget/TextView;

    aget-object p4, p4, p2

    .line 189
    aget-object p6, p5, p2

    invoke-virtual {p4, p6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_60

    move p6, p8

    goto :goto_61

    :cond_60
    move p6, p9

    .line 190
    :goto_61
    invoke-virtual {p4, p6}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p3, :cond_69

    .line 191
    sget-object p6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_6b

    :cond_69
    sget-object p6, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_6b
    invoke-virtual {p4, p6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p3, :cond_86

    .line 193
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 194
    invoke-virtual {p3, p7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p6, 0x41400000    # 12.0f

    .line 195
    invoke-direct {p0, p6}, Lorg/lunaris/dolby/info/HrirRow$PickerView;->dp(F)I

    move-result p6

    int-to-float p6, p6

    invoke-virtual {p3, p6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 196
    invoke-virtual {p4, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_8a

    :cond_86
    const/4 p3, 0x0

    .line 198
    invoke-virtual {p4, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_8a
    add-int/lit8 p2, p2, 0x1

    goto :goto_4c

    :cond_8d
    return-void
.end method
