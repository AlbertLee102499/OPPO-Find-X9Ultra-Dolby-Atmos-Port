.class final Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;
.super Landroid/widget/LinearLayout;
.source "Ac4SettingsRow.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/lunaris/dolby/info/Ac4SettingsRow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TunePickerView"
.end annotation


# instance fields
.field private final btns:[Landroid/widget/TextView;

.field private final descView:Landroid/widget/TextView;

.field private final dp:F

.field private selected:I

.field private final titleView:Landroid/widget/TextView;

.field private final track:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 14

    .line 137
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x4

    .line 133
    new-array v1, v0, [Landroid/widget/TextView;

    iput-object v1, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->btns:[Landroid/widget/TextView;

    const/4 v1, 0x2

    .line 134
    iput v1, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->selected:I

    .line 138
    invoke-virtual {p0}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iput v1, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp:F

    const/4 v1, 0x1

    .line 139
    invoke-virtual {p0, v1}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->setOrientation(I)V

    .line 140
    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x40000000    # 2.0f

    .line 142
    invoke-direct {p0, v2}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {p0, v6}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp(F)I

    move-result v6

    invoke-direct {p0, v2}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp(F)I

    move-result v7

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {p0, v8}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp(F)I

    move-result v9

    invoke-virtual {p0, v5, v6, v7, v9}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->setPadding(IIII)V

    .line 144
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->titleView:Landroid/widget/TextView;

    const/high16 v6, 0x41700000    # 15.0f

    .line 145
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 146
    sget-object v6, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 147
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->addView(Landroid/view/View;)V

    .line 149
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->descView:Landroid/widget/TextView;

    const/high16 v6, 0x41480000    # 12.5f

    .line 150
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 151
    invoke-direct {p0, v2}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp(F)I

    move-result v2

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {p0, v7}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp(F)I

    move-result v7

    const/4 v9, 0x0

    invoke-virtual {v5, v9, v2, v9, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 152
    invoke-virtual {p0, v5}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->addView(Landroid/view/View;)V

    .line 154
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->track:Landroid/widget/LinearLayout;

    .line 155
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 156
    invoke-direct {p0, v8}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp(F)I

    move-result v5

    invoke-direct {p0, v8}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp(F)I

    move-result v7

    invoke-direct {p0, v8}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp(F)I

    move-result v10

    invoke-direct {p0, v8}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp(F)I

    move-result v11

    invoke-virtual {v2, v5, v7, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 157
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 159
    invoke-virtual {p0, v2}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->addView(Landroid/view/View;)V

    move v2, v9

    :goto_98
    if-ge v2, v0, :cond_d7

    .line 163
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 164
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42180000    # 38.0f

    invoke-direct {p0, v5}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp(F)I

    move-result v5

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v9, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v2, :cond_b5

    .line 165
    invoke-direct {p0, v8}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp(F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 166
    :cond_b5
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x11

    .line 167
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 168
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 169
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 170
    new-instance v4, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView$$ExternalSyntheticLambda0;

    invoke-direct {v4, v2}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView$$ExternalSyntheticLambda0;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 174
    iget-object v4, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->btns:[Landroid/widget/TextView;

    aput-object v3, v4, v2

    .line 175
    iget-object v4, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->track:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_98

    :cond_d7
    return-void
.end method

.method private dp(F)I
    .registers 2

    .line 180
    iget p0, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp:F

    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$new$0(ILandroid/view/View;)V
    .registers 3

    const/4 v0, 0x6

    .line 171
    invoke-virtual {p1, v0}, Landroid/view/View;->performHapticFeedback(I)Z

    .line 172
    invoke-static {p0}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->-$$Nest$smonTuneSelect(I)V

    return-void
.end method


# virtual methods
.method update(IZZIIIII)V
    .registers 12

    .line 185
    iput p1, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->selected:I

    .line 186
    iget-object v0, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->titleView:Landroid/widget/TextView;

    if-eqz p2, :cond_9

    const-string v1, "IMS \u8c03\u97f3\uff08\u4ec5\u65e0\u5bf9\u8c61\u751f\u6548\uff0c\u5b9e\u65f6\uff09"

    goto :goto_b

    :cond_9
    const-string v1, "AC4 IMS tuning (IMS only, live)"

    :goto_b
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 187
    iget-object v0, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->titleView:Landroid/widget/TextView;

    invoke-virtual {v0, p7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 188
    iget-object p7, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->descView:Landroid/widget/TextView;

    invoke-static {p1, p2, p3}, Lorg/lunaris/dolby/info/Ac4SettingsRow;->-$$Nest$smtuneDesc(IZZ)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p7, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    iget-object p1, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->descView:Landroid/widget/TextView;

    invoke-virtual {p1, p8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 191
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 192
    invoke-virtual {p1, p4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p3, 0x41800000    # 16.0f

    .line 193
    invoke-direct {p0, p3}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp(F)I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p1, p3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 194
    iget-object p3, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->track:Landroid/widget/LinearLayout;

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x3

    const/4 p3, 0x2

    const/4 p4, 0x4

    const/4 p7, 0x1

    const/4 v0, 0x0

    if-eqz p2, :cond_52

    .line 197
    new-array p2, p4, [Ljava/lang/String;

    const-string v1, "\u5173\u95ed"

    aput-object v1, p2, v0

    const-string v1, "1 \u6e05\u6f88"

    aput-object v1, p2, p7

    const-string v1, "2 \u675c\u6bd4"

    aput-object v1, p2, p3

    const-string p3, "3 \u6d53\u90c1"

    aput-object p3, p2, p1

    goto :goto_64

    .line 198
    :cond_52
    new-array p2, p4, [Ljava/lang/String;

    const-string v1, "Off"

    aput-object v1, p2, v0

    const-string v1, "1 Clear"

    aput-object v1, p2, p7

    const-string v1, "2 Dolby"

    aput-object v1, p2, p3

    const-string p3, "3 Rich"

    aput-object p3, p2, p1

    :goto_64
    move p1, v0

    :goto_65
    if-ge p1, p4, :cond_a8

    .line 200
    iget p3, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->selected:I

    if-ne p1, p3, :cond_6d

    move p3, p7

    goto :goto_6e

    :cond_6d
    move p3, v0

    .line 201
    :goto_6e
    iget-object v1, p0, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->btns:[Landroid/widget/TextView;

    aget-object v1, v1, p1

    .line 202
    aget-object v2, p2, p1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_7b

    move v2, p6

    goto :goto_7c

    :cond_7b
    move v2, p8

    .line 203
    :goto_7c
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p3, :cond_84

    .line 204
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    goto :goto_86

    :cond_84
    sget-object v2, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    :goto_86
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p3, :cond_a1

    .line 206
    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 207
    invoke-virtual {p3, p5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 208
    invoke-direct {p0, v2}, Lorg/lunaris/dolby/info/Ac4SettingsRow$TunePickerView;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p3, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 209
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_a5

    :cond_a1
    const/4 p3, 0x0

    .line 211
    invoke-virtual {v1, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_a5
    add-int/lit8 p1, p1, 0x1

    goto :goto_65

    :cond_a8
    return-void
.end method
