.class public final Lcom/jichi/ob/ui/AboutFragment;
.super Landroidx/fragment/app/Fragment;
.source "AboutFragment.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jichi/ob/ui/AboutFragment$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\u0018\u0000 \u00132\u00020\u0001:\u0001\u0013B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J&\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\n2\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u000c2\u0008\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0016J\u001a\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u00082\u0008\u0010\r\u001a\u0004\u0018\u00010\u000eH\u0016J\u0008\u0010\u0012\u001a\u00020\u0010H\u0002R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0082D\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0014"
    }
    d2 = {
        "Lcom/jichi/ob/ui/AboutFragment;",
        "Landroidx/fragment/app/Fragment;",
        "<init>",
        "()V",
        "clubUrl",
        "",
        "githubUrl",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "container",
        "Landroid/view/ViewGroup;",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onViewCreated",
        "",
        "view",
        "showDisclaimerDialog",
        "Companion",
        "app_devRelease"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lcom/jichi/ob/ui/AboutFragment$Companion;

.field private static final DISCLAIMER_TEXT:Ljava/lang/String;


# instance fields
.field private final clubUrl:Ljava/lang/String;

.field private final githubUrl:Ljava/lang/String;


# direct methods

.method public static synthetic $r8$lambda$copyTrialMail(Lcom/jichi/ob/ui/AboutFragment;)Lkotlin/Unit;
    .locals 5

    invoke-virtual {p0}, Lcom/jichi/ob/ui/AboutFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "clipboard"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ClipboardManager;

    const-string/jumbo v2, "\u4f53\u9a8c\u7801\u90ae\u7bb1"

    check-cast v2, Ljava/lang/CharSequence;

    const-string/jumbo v3, "wibox.svip@gmail.com"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v2, v3}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    const-string/jumbo v1, "\u90ae\u7bb1\u5df2\u590d\u5236\uff1awibox.svip@gmail.com"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public static synthetic $r8$lambda$openTrialMail(Lcom/jichi/ob/ui/AboutFragment;)Lkotlin/Unit;
    .locals 8

    invoke-virtual {p0}, Lcom/jichi/ob/ui/AboutFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.SENDTO"

    const-string/jumbo v3, "mailto:wibox.svip@gmail.com"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v2, "android.intent.extra.SUBJECT"

    const-string/jumbo v3, "\u4f53\u9a8c\u7801\u7533\u8bf7"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    new-instance v2, Lcom/jichi/ob/util/TrialLicense;

    invoke-direct {v2, v0}, Lcom/jichi/ob/util/TrialLicense;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Lcom/jichi/ob/util/TrialLicense;->getDeviceId()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "\u8bbe\u5907\u7801\uff1a"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "\n\u6635\u79f0\uff1a\n\u6296\u97f3\u53f7\uff1a\n\u7533\u8bf7\u8bf4\u660e\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.intent.extra.TEXT"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object v2

    if-nez v2, :cond_has_mail

    const-string/jumbo v1, "\u672a\u627e\u5230\u90ae\u4ef6\u5ba2\u6237\u7aef\uff0c\u8bf7\u624b\u52a8\u53d1\u9001\u81f3 wibox.svip@gmail.com"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_mail_end

    :cond_has_mail
    :try_start_0
    invoke-virtual {p0, v1}, Lcom/jichi/ob/ui/AboutFragment;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    goto :goto_mail_end

    :catch_0
    const-string/jumbo v1, "\u672a\u627e\u5230\u90ae\u4ef6\u5ba2\u6237\u7aef\uff0c\u8bf7\u624b\u52a8\u53d1\u9001\u81f3 wibox.svip@gmail.com"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_mail_end
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public static synthetic $r8$lambda$0Y0CAeTv7YQkXG6cUU397xy9-UU(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jichi/ob/ui/AboutFragment;->onViewCreated$lambda$3(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Eh-ilNO3DLWDTEa09I4NxS7qR1I(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jichi/ob/ui/AboutFragment;->onViewCreated$lambda$2(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$N3KZSKGtZ7RhsL-PfOerwhVNxi0(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jichi/ob/ui/AboutFragment;->onViewCreated$lambda$4(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bFsqRsW41Qi7K4La0p7Zs6jpUpU(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jichi/ob/ui/AboutFragment;->onViewCreated$lambda$1(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fFUXosSi89VB5uz2tDO4eZUhL0o(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jichi/ob/ui/AboutFragment;->showDisclaimerDialog$lambda$6(Landroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$i08czdZdizDurkWb3VjFl4RQfLA(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jichi/ob/ui/AboutFragment;->onViewCreated$lambda$5(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wQFc8Vt5PtcQ8ZbwwrmKfJ8v8t0(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jichi/ob/ui/AboutFragment;->onViewCreated$lambda$0(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jichi/ob/ui/AboutFragment$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jichi/ob/ui/AboutFragment$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jichi/ob/ui/AboutFragment;->Companion:Lcom/jichi/ob/ui/AboutFragment$Companion;

    .line 172
    const-string/jumbo v0, "\u3010\u5f00\u6e90\u514d\u8d39 \u00b7 \u4ec5\u4f9b\u4ea4\u6d41\u5b66\u4e60\u3011\n\u672c\u8f6f\u4ef6\u4e3a\u4e2a\u4eba\u5f00\u53d1\u8005\u7ef4\u62a4\u7684\u514d\u8d39\u5f00\u6e90\u9879\u76ee\uff0c\u4ec5\u7528\u4e8e\u9a91\u884c\u8fd0\u52a8\u6570\u636e\u8de8\u5e73\u53f0\u4e92\u901a\u7684\u4ea4\u6d41\u5b66\u4e60\u4e4b\u76ee\u7684\uff0c\u4e0d\u7528\u4e8e\u4efb\u4f55\u5546\u4e1a\u7528\u9014\u3002\u60a8\u53ef\u81ea\u7531\u4f7f\u7528\u3001\u5b66\u4e60\u3001\u4f20\u64ad\u672c\u8f6f\u4ef6\uff0c\u4f46\u9700\u9075\u5b88\u76f8\u5e94\u5f00\u6e90\u8bb8\u53ef\u6761\u6b3e\u3002\n\n\u3010\u975e\u5b98\u65b9\u5173\u8054\u58f0\u660e\u3011\n\u672c\u8f6f\u4ef6\u4e0e iGPSPORT\uff08\u8ff9\u9a70\uff09\u3001\u8fc8\u91d1\u3001\u9ed1\u9e1f\u5355\u8f66\u3001\u884c\u8005\u3001\u6377\u5b89\u7279\u3001\u9ad8\u9a70\u3001\u4f73\u660e\u3001Wahoo\u3001Outbase \u7b49\u5e73\u53f0\uff0c\u4ee5\u53ca OneLap\u3001Strava\u3001Intervals.icu \u7b49\uff0c\u5747\u65e0\u4efb\u4f55\u96b6\u5c5e\u3001\u5408\u4f5c\u3001\u6388\u6743\u6216\u80cc\u4e66\u5173\u7cfb\uff0c\u5e76\u975e\u4e0a\u8ff0\u4efb\u4e00\u5e73\u53f0\u7684\u5b98\u65b9\u51fa\u54c1\u3002\u6587\u4e2d\u5e73\u53f0\u540d\u79f0\u3001\u5546\u6807\u5f52\u5176\u6743\u5229\u4eba\u6240\u6709\u3002\n\n\u3010\u98ce\u9669\u81ea\u62c5 \u00b7 \u65e0\u62c5\u4fdd\u3011\n\u672c\u8f6f\u4ef6\u6309\"\u73b0\u72b6\"\uff08AS-IS\uff09\u63d0\u4f9b\uff0c\u4e0d\u9644\u5e26\u4efb\u4f55\u660e\u793a\u6216\u9ed8\u793a\u62c5\u4fdd\u3002\u56e0\u4f7f\u7528\u672c\u8f6f\u4ef6\uff08\u5305\u62ec\u4f46\u4e0d\u9650\u4e8e\u6570\u636e\u540c\u6b65\u3001\u683c\u5f0f\u8f6c\u6362\u3001\u767b\u5f55\u3001\u4e0a\u4f20\u3001\u4e0b\u8f7d\u3001\u81ea\u52a8\u540c\u6b65\u7b49\uff09\u800c\u4ea7\u751f\u7684\u6570\u636e\u504f\u5dee\u6216\u4e22\u5931\u3001\u8d26\u53f7\u5f02\u5e38\u3001\u5e73\u53f0\u9650\u5236\u6216\u5c01\u7981\u3001\u7b2c\u4e09\u65b9\u7d22\u8d54\u7b49\u4e00\u5207\u540e\u679c\uff0c\u5747\u7531\u4f7f\u7528\u8005\u81ea\u884c\u627f\u62c5\uff0c\u4f5c\u8005\u4e0d\u627f\u62c5\u4efb\u4f55\u8d23\u4efb\u3002\n\n\u3010\u6570\u636e\u4e0e\u9690\u79c1\u3011\n\u672c\u8f6f\u4ef6\u4e0d\u6536\u96c6\u60a8\u7684\u4e2a\u4eba\u6570\u636e\uff0c\u4ea6\u4e0d\u5411\u4efb\u4f55\u7b2c\u4e09\u65b9\u6216\u4f5c\u8005\u670d\u52a1\u5668\u4f20\u8f93\u60a8\u7684\u6570\u636e\u3002\u8d26\u53f7\u51ed\u8bc1\u4ec5\u4fdd\u5b58\u5728\u8bbe\u5907\u672c\u5730\uff1b\u6d3b\u52a8\u6570\u636e\u4ec5\u5728\u60a8\u4e3b\u52a8\u89e6\u53d1\u540c\u6b65\u65f6\uff0c\u4e0a\u4f20\u81f3\u60a8\u9009\u62e9\u7684\u76ee\u6807\u5e73\u53f0\u3002\n\n\u3010\u7b2c\u4e09\u65b9\u670d\u52a1\u6761\u6b3e\u3011\n\u4f7f\u7528\u8005\u5e94\u81ea\u884c\u9605\u8bfb\u5e76\u9075\u5b88\u5404\u76ee\u6807\u5e73\u53f0\u7684\u670d\u52a1\u6761\u6b3e\u4e0e\u9690\u79c1\u653f\u7b56\uff1b\u56e0\u4f7f\u7528\u672c\u8f6f\u4ef6\u88ab\u67d0\u5e73\u53f0\u8ba4\u5b9a\u8fdd\u53cd\u5176\u6761\u6b3e\u5e76\u53d7\u5230\u5904\u7406\u7684\u98ce\u9669\uff0c\u7531\u4f7f\u7528\u8005\u81ea\u884c\u627f\u62c5\u3002\u5efa\u8bae\u5408\u89c4\u3001\u9002\u5ea6\u4f7f\u7528\u3002\n\n\u3010\u6570\u636e\u51c6\u786e\u6027\u3011\n\u8de8\u5e73\u53f0\u540c\u6b65\u6d89\u53ca FIT/GPX \u7b49\u683c\u5f0f\u7684\u89e3\u6790\u8f6c\u6362\uff0c\u8f6c\u6362\u540e\u7684\u91cc\u7a0b\u3001\u5747\u901f\u7b49\u6570\u636e\u53ef\u80fd\u4e0e\u6e90\u5e73\u53f0\u53ca\u5b98\u65b9\u663e\u793a\u5b58\u5728\u5dee\u5f02\uff0c\u8bf7\u4ee5\u5404\u5e73\u53f0\u5b98\u65b9\u6570\u636e\u4e3a\u51c6\u6838\u5bf9\u3002\n\n\u3010\u8d5e\u8d4f\u81ea\u613f\u3011\n\u672c\u8f6f\u4ef6\u5b8c\u5168\u514d\u8d39\u3002\u9875\u9762\u4e2d\u7684\u8d5e\u8d4f\u4e3a\u81ea\u613f\u3001\u65e0\u507f\u7684\u8d60\u4e0e\u884c\u4e3a\uff0c\u4e0d\u6784\u6210\u8d2d\u4e70\u5546\u54c1\u6216\u670d\u52a1\u7684\u5bf9\u4ef7\uff0c\u4ea6\u4e0d\u6784\u6210\u4efb\u4f55\u670d\u52a1\u5408\u540c\u5173\u7cfb\uff0c\u4e0d\u9644\u5e26\u4efb\u4f55\u552e\u540e\u4e49\u52a1\u3002\n\n\u3010\u7248\u672c\u4e0e\u53d8\u66f4\u3011\n\u672c\u9879\u76ee\u4e3a\u4e2a\u4eba\u5f00\u6e90\u9879\u76ee\uff0c\u4f5c\u8005\u4fdd\u7559\u968f\u65f6\u4fee\u6539\u3001\u66f4\u65b0\u6216\u505c\u6b62\u7ef4\u62a4\u7684\u6743\u5229\u3002\u4efb\u4f55\u7248\u672c\u7684\u529f\u80fd\u4e0e\u517c\u5bb9\u6027\u5747\u53ef\u80fd\u968f\u5404\u5e73\u53f0\u63a5\u53e3\u53d8\u5316\u800c\u6539\u53d8\u3002\n\n\u2014\u2014 \u4e2d\u82f1\u53cc\u8bed / Bilingual \u2014\u2014\n\n[Open-Source & Free]\nThis software is a free open-source project maintained by an individual developer, provided solely for the exchange and learning of cross-platform sports-data synchronization, and not for any commercial purpose.\n\n[No Affiliation]\nThis software has no affiliation, cooperation, authorization or endorsement relationship with iGPSPORT, Magene, Blackbird, Xingzhe, Giant, COROS, Garmin, Wahoo, Outbase, OneLap, Strava, Intervals.icu or any other platform, and is not an official product of any of them.\n\n[Use at Your Own Risk]\nThe software is provided on an \"AS-IS\" basis without any express or implied warranties. All consequences arising from its use (including but not limited to data synchronization, format conversion, login, upload, download and auto-sync), such as data deviation or loss, account abnormality, platform restriction or suspension, or third-party claims, shall be borne solely by the user. The author accepts no liability.\n\n[Data & Privacy]\nThis software does not collect your personal data, nor does it transmit your data to any third party or author-controlled server. All credentials are stored locally on your device; activity data is uploaded only to the destination platforms you select when you actively trigger a synchronization.\n\n[Third-Party Terms]\nUsers shall read and comply with the Terms of Service and privacy policies of each destination platform. Any risk of being deemed to violate such terms and of resulting measures shall be borne by the user. Please use in a compliant and moderate manner.\n\n[Data Accuracy]\nCross-platform synchronization involves parsing and conversion of FIT/GPX and other formats. Converted data (distance, average speed, etc.) may differ from the source platform and official values; please verify against official data.\n\n[Donation]\nThe software is completely free. Any donation is a voluntary and gratuitous gift, which does not constitute consideration for any goods or services, nor any service contract, and carries no after-sales obligation.\n\n[Version & Changes]\nThis is a personal open-source project. The author reserves the right to modify, update or discontinue it at any time. Features and compatibility may change with platform interfaces.\n\n\u672c\u58f0\u660e\u4ee5\u4e2d\u6587\u4e3a\u57fa\u51c6\u7248\u672c / The Chinese version shall prevail in case of any conflict."

    sput-object v0, Lcom/jichi/ob/ui/AboutFragment;->DISCLAIMER_TEXT:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 31
    const-string v0, "https://outbase.cn/zeusfit/zeusfit-mk/sharePage.html?_bid=1005477&type=club&clubId=MTAxMjgz&timestamp=1787569599904&sign=b4604ad9041551e64ce90ea385a0029f"

    iput-object v0, p0, Lcom/jichi/ob/ui/AboutFragment;->clubUrl:Ljava/lang/String;

    .line 32
    const-string v0, "https://github.com/Anathleticbicyclist/sports-data-sync-multiplatform"

    iput-object v0, p0, Lcom/jichi/ob/ui/AboutFragment;->githubUrl:Ljava/lang/String;

    return-void
.end method

.method public static final synthetic access$getClubUrl$p(Lcom/jichi/ob/ui/AboutFragment;)Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/jichi/ob/ui/AboutFragment;->clubUrl:Ljava/lang/String;

    return-object p0
.end method

.method public static final synthetic access$getGithubUrl$p(Lcom/jichi/ob/ui/AboutFragment;)Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/jichi/ob/ui/AboutFragment;->githubUrl:Ljava/lang/String;

    return-object p0
.end method

.method private static final onViewCreated$lambda$0(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V
    .locals 1

    .line 75
    sget-object p1, Lcom/jichi/ob/util/UpdateChecker;->INSTANCE:Lcom/jichi/ob/util/UpdateChecker;

    invoke-virtual {p0}, Lcom/jichi/ob/ui/AboutFragment;->requireContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "requireContext(...)"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-virtual {p1, p0, v0}, Lcom/jichi/ob/util/UpdateChecker;->check(Landroid/content/Context;Z)V

    return-void
.end method

.method private static final onViewCreated$lambda$1(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V
    .locals 0

    .line 79
    invoke-direct {p0}, Lcom/jichi/ob/ui/AboutFragment;->showDisclaimerDialog()V

    return-void
.end method

.method private static final onViewCreated$lambda$2(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V
    .locals 1

    .line 83
    :try_start_0
    invoke-virtual {p0}, Lcom/jichi/ob/ui/AboutFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of p1, p0, Lcom/jichi/ob/MainActivity;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    check-cast p0, Lcom/jichi/ob/MainActivity;

    goto :goto_0

    :cond_0
    move-object p0, v0

    :goto_0
    if-eqz p0, :cond_1

    const/4 p1, 0x1

    invoke-static {p0, v0, p1, v0}, Lcom/jichi/ob/MainActivity;->openRecordCenter$default(Lcom/jichi/ob/MainActivity;Ljava/lang/String;ILjava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private static final onViewCreated$lambda$3(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V
    .locals 0

    .line 86
    :try_start_0
    invoke-virtual {p0}, Lcom/jichi/ob/ui/AboutFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of p1, p0, Lcom/jichi/ob/MainActivity;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/jichi/ob/MainActivity;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/jichi/ob/MainActivity;->openMerge()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private static final onViewCreated$lambda$4(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V
    .locals 0

    .line 90
    :try_start_0
    invoke-virtual {p0}, Lcom/jichi/ob/ui/AboutFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of p1, p0, Lcom/jichi/ob/MainActivity;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/jichi/ob/MainActivity;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    sget-object p1, Lcom/jichi/ob/model/DataSource;->Companion:Lcom/jichi/ob/model/DataSource$Companion;

    invoke-virtual {p1}, Lcom/jichi/ob/model/DataSource$Companion;->labLoginPlatforms()Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jichi/ob/MainActivity;->openLabLogin(Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private static final onViewCreated$lambda$5(Lcom/jichi/ob/ui/AboutFragment;Landroid/view/View;)V
    .locals 0

    .line 95
    :try_start_0
    invoke-virtual {p0}, Lcom/jichi/ob/ui/AboutFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p0

    instance-of p1, p0, Lcom/jichi/ob/MainActivity;

    if-eqz p1, :cond_0

    check-cast p0, Lcom/jichi/ob/MainActivity;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/jichi/ob/MainActivity;->showLicenseInfoDialog()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method private final showDisclaimerDialog()V
    .locals 5

    .line 107
    new-instance v0, Landroid/app/Dialog;

    invoke-virtual {p0}, Lcom/jichi/ob/ui/AboutFragment;->requireContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 108
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 109
    invoke-virtual {p0}, Lcom/jichi/ob/ui/AboutFragment;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    sget v2, Lcom/jichi/ob/R$layout;->dialog_disclaimer:I

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    .line 110
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 111
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_0

    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    check-cast v3, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 112
    :cond_0
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {p0}, Lcom/jichi/ob/ui/AboutFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v3, v3

    const v4, 0x3f5c28f6    # 0.86f

    mul-float/2addr v3, v4

    float-to-int v3, v3

    const/4 v4, -0x2

    invoke-virtual {v2, v3, v4}, Landroid/view/Window;->setLayout(II)V

    .line 113
    :cond_1
    sget v2, Lcom/jichi/ob/R$id;->tvDisclaimerContent:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    sget-object v3, Lcom/jichi/ob/ui/AboutFragment;->DISCLAIMER_TEXT:Ljava/lang/String;

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 114
    sget v2, Lcom/jichi/ob/R$id;->btnDisclaimerClose:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    new-instance v2, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0}, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda6;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private static final showDisclaimerDialog$lambda$6(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 114
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const-string p3, "inflater"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 35
    sget p3, Lcom/jichi/ob/R$layout;->fragment_about:I

    const/4 v0, 0x0

    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 12

    const-string/jumbo v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 41
    invoke-virtual {p0}, Lcom/jichi/ob/ui/AboutFragment;->requireContext()Landroid/content/Context;

    move-result-object p2

    sget v0, Lcom/jichi/ob/R$color;->primary:I

    invoke-static {p2, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result p2

    .line 46
    new-instance v0, Landroid/text/SpannableString;

    const-string/jumbo v1, "\u9e21\u7fc5\u5e78\u54f2\u8fc8\u8fdbOB\u540c\u6b65\u5de5\u5177:\u5f00\u53d1\u8005\u4ff1\u4e50\u90e8"

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-direct {v0, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    const/4 v6, 0x6

    const/4 v7, 0x0

    .line 47
    const-string/jumbo v3, "\u5f00\u53d1\u8005\u4ff1\u4e50\u90e8"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v1

    .line 48
    new-instance v2, Lcom/jichi/ob/ui/AboutFragment$onViewCreated$1;

    invoke-direct {v2, p0}, Lcom/jichi/ob/ui/AboutFragment$onViewCreated$1;-><init>(Lcom/jichi/ob/ui/AboutFragment;)V

    .line 52
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v1

    const/16 v5, 0x21

    .line 48
    invoke-virtual {v0, v2, v1, v4, v5}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 53
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v2, p2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, v1

    invoke-virtual {v0, v2, v1, v3, v5}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 54
    sget v1, Lcom/jichi/ob/R$id;->tvClubLink:I

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 55
    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 61
    new-instance v0, Landroid/text/SpannableString;

    const-string/jumbo v1, "\u27a0\u66f4\u65b0\u5730\u5740\u9e21\u7fc5\u5e78\u54f2\u8fc8\u8fdbOB\uff08\u5f00\u53d1\u4f53\u9a8c\u7248\uff09 \u5f00\u53d1\u7248:Github\u9879\u76ee"

    move-object v6, v1

    check-cast v6, Ljava/lang/CharSequence;

    invoke-direct {v0, v6}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    const/4 v10, 0x6

    const/4 v11, 0x0

    .line 62
    const-string v7, "Github\u9879\u76ee"

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;Ljava/lang/String;IZILjava/lang/Object;)I

    move-result v1

    .line 63
    new-instance v2, Lcom/jichi/ob/ui/AboutFragment$onViewCreated$2;

    invoke-direct {v2, p0}, Lcom/jichi/ob/ui/AboutFragment$onViewCreated$2;-><init>(Lcom/jichi/ob/ui/AboutFragment;)V

    .line 67
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, v1

    .line 63
    invoke-virtual {v0, v2, v1, v3, v5}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 68
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v2, p2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result p2

    add-int/2addr p2, v1

    invoke-virtual {v0, v2, v1, p2, v5}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 69
    sget p2, Lcom/jichi/ob/R$id;->tvUpdateLink:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 70
    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 71
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 74
    sget p2, Lcom/jichi/ob/R$id;->btnCheckUpdate:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    if-eqz p2, :cond_0

    new-instance v0, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda0;-><init>(Lcom/jichi/ob/ui/AboutFragment;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 79
    :cond_0
    sget p2, Lcom/jichi/ob/R$id;->tvDisclaimerLink:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    if-eqz p2, :cond_1

    new-instance v0, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda1;-><init>(Lcom/jichi/ob/ui/AboutFragment;)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    :cond_1
    sget p2, Lcom/jichi/ob/R$id;->cardRecordCenter:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/google/android/material/card/MaterialCardView;

    if-eqz p2, :cond_2

    new-instance v0, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda2;-><init>(Lcom/jichi/ob/ui/AboutFragment;)V

    invoke-virtual {p2, v0}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 85
    :cond_2
    sget p2, Lcom/jichi/ob/R$id;->cardMerge:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/google/android/material/card/MaterialCardView;

    if-eqz p2, :cond_3

    new-instance v0, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda3;-><init>(Lcom/jichi/ob/ui/AboutFragment;)V

    invoke-virtual {p2, v0}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 88
    :cond_3
    sget p2, Lcom/jichi/ob/R$id;->cardHeatmap:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/google/android/material/card/MaterialCardView;

    if-eqz p2, :cond_4

    new-instance v0, Lcom/jichi/ob/heatmap/HeatmapEntryClick;

    invoke-direct {v0}, Lcom/jichi/ob/heatmap/HeatmapEntryClick;-><init>()V

    invoke-virtual {p2, v0}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_4
    sget p2, Lcom/jichi/ob/R$id;->cardBikeComputer:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/google/android/material/card/MaterialCardView;

    if-eqz p2, :cond_5

    new-instance v0, Lcom/jichi/bikecomputer/BikeComputerEntryClick;

    invoke-direct {v0}, Lcom/jichi/bikecomputer/BikeComputerEntryClick;-><init>()V

    invoke-virtual {p2, v0}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_5
    sget p2, Lcom/jichi/ob/R$id;->cardLabLogin:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/google/android/material/card/MaterialCardView;

    if-eqz p2, :cond_6

    new-instance v0, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda4;-><init>(Lcom/jichi/ob/ui/AboutFragment;)V

    invoke-virtual {p2, v0}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 94
    :cond_6
    sget p2, Lcom/jichi/ob/R$id;->cardLicense:I

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Lcom/google/android/material/card/MaterialCardView;

    if-eqz p2, :cond_7

    new-instance v0, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda5;-><init>(Lcom/jichi/ob/ui/AboutFragment;)V

    invoke-virtual {p2, v0}, Lcom/google/android/material/card/MaterialCardView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 99
    :cond_7
    move-object v4, p1

    :try_start_0
    new-instance p2, Lcom/jichi/ob/util/TrialLicense;

    invoke-virtual {p0}, Lcom/jichi/ob/ui/AboutFragment;->requireContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "requireContext(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p2, v0}, Lcom/jichi/ob/util/TrialLicense;-><init>(Landroid/content/Context;)V

    .line 100
    sget v0, Lcom/jichi/ob/R$id;->tvLicenseInfo:I

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p1, :cond_8

    .line 101
    invoke-virtual {p2}, Lcom/jichi/ob/util/TrialLicense;->getLicenseType()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/jichi/ob/util/TrialLicense;->getLicenseExpiry()Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    check-cast p2, Ljava/lang/CharSequence;

    .line 100
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_8
    sget v0, Lcom/jichi/ob/R$id;->tvTrialMailHint:I

    invoke-virtual {v4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_mail_a

    new-instance v1, Lcom/jichi/ob/util/TrialLicense;

    invoke-virtual {p0}, Lcom/jichi/ob/ui/AboutFragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/jichi/ob/util/TrialLicense;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lcom/jichi/ob/util/TrialLicense;->getDeviceId()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\u672c\u673a\u8bbe\u5907\u7801\uff1a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_mail_a
    sget v0, Lcom/jichi/ob/R$id;->btnCopyTrialMail:I

    invoke-virtual {v4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_mail_b

    new-instance v1, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda7;-><init>(Lcom/jichi/ob/ui/AboutFragment;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_mail_b
    sget v0, Lcom/jichi/ob/R$id;->btnOpenTrialMail:I

    invoke-virtual {v4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_mail_c

    new-instance v1, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/jichi/ob/ui/AboutFragment$$ExternalSyntheticLambda8;-><init>(Lcom/jichi/ob/ui/AboutFragment;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_mail_c
    return-void
.end method
