.class final Lcom/jichi/ob/api/KeepApi$downloadGpx$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "KeepApi.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jichi/ob/api/KeepApi;->downloadGpx(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-[B>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nKeepApi.kt\nKotlin\n*S Kotlin\n*F\n+ 1 KeepApi.kt\ncom/jichi/ob/api/KeepApi$downloadGpx$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,785:1\n1#2:786\n1563#3:787\n1634#3,3:788\n*S KotlinDebug\n*F\n+ 1 KeepApi.kt\ncom/jichi/ob/api/KeepApi$downloadGpx$2\n*L\n402#1:787\n402#1:788,3\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0012\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.jichi.ob.api.KeepApi$downloadGpx$2"
    f = "KeepApi.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $runId:Ljava/lang/String;

.field final synthetic $token:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Lcom/jichi/ob/api/KeepApi;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/jichi/ob/api/KeepApi;Lkotlin/coroutines/Continuation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lcom/jichi/ob/api/KeepApi;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/jichi/ob/api/KeepApi$downloadGpx$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->$runId:Ljava/lang/String;

    iput-object p2, p0, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->$token:Ljava/lang/String;

    iput-object p3, p0, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    const/4 v0, 0x2

    invoke-direct {p0, v0, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;

    iget-object v1, p0, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->$runId:Ljava/lang/String;

    iget-object v2, p0, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->$token:Ljava/lang/String;

    iget-object v3, p0, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/jichi/ob/api/KeepApi;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-[B>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 67
    .param p1, "$result"    # Ljava/lang/Object;

    move-object/from16 v1, p0

    const-string v2, "/"

    const-string v0, "|"

    const-string v3, ""

    const-string v4, "KeepApi"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 261
    iget v5, v1, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->label:I

    packed-switch v5, :pswitch_data_72e

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1a
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 262
    nop

    .line 265
    :try_start_1e
    iget-object v5, v1, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->$runId:Ljava/lang/String;

    .line 266
    .local v5, "id":Ljava/lang/String;
    move-object v6, v3

    .line 267
    .local v6, "typeHint":Ljava/lang/String;
    iget-object v7, v1, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->$runId:Ljava/lang/String;

    check-cast v7, Ljava/lang/CharSequence;

    move-object v8, v0

    check-cast v8, Ljava/lang/CharSequence;

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static {v7, v8, v11, v9, v10}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_62

    .line 268
    iget-object v7, v1, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->$runId:Ljava/lang/String;

    move-object v12, v7

    check-cast v12, Ljava/lang/CharSequence;

    new-array v13, v8, [Ljava/lang/String;

    aput-object v0, v13, v11

    const/16 v16, 0x6

    const/16 v17, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v12 .. v17}, Lkotlin/text/StringsKt;->split$default(Ljava/lang/CharSequence;[Ljava/lang/String;ZIILjava/lang/Object;)Ljava/util/List;

    move-result-object v0

    .line 269
    .local v0, "parts":Ljava/util/List;
    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    move-object v5, v7

    .line 270
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v8, v7, :cond_54

    const/4 v7, 0x1

    goto :goto_55

    :cond_54
    const/4 v7, 0x0

    :goto_55
    if-eqz v7, :cond_5c

    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    goto :goto_5f

    :cond_5c
    move v7, v8

    .line 786
    .local v7, "it":I
    const/4 v12, 0x0

    .line 270
    .local v12, "$i$a$-getOrElse-KeepApi$downloadGpx$2$1":I
    move-object v7, v3

    .end local v7    # "it":I
    .end local v12    # "$i$a$-getOrElse-KeepApi$downloadGpx$2$1":I
    :goto_5f
    check-cast v7, Ljava/lang/String;

    move-object v6, v7

    .line 272
    .end local v0    # "parts":Ljava/util/List;
    :cond_62
    nop

    .line 273
    const-string v0, "_cy"

    invoke-static {v5, v0, v11, v9, v10}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_69} :catch_722

    const-string v7, "training"

    const-string v12, "running"

    const-string v13, "hiking"

    const-string v14, "cycling"

    if-eqz v0, :cond_75

    move-object v0, v14

    goto :goto_94

    .line 274
    :cond_75
    :try_start_75
    const-string v0, "_hk"

    invoke-static {v5, v0, v11, v9, v10}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7f

    move-object v0, v13

    goto :goto_94

    .line 275
    :cond_7f
    const-string v0, "_rn"

    invoke-static {v5, v0, v11, v9, v10}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_89

    move-object v0, v12

    goto :goto_94

    .line 276
    :cond_89
    const-string v0, "_tr"

    invoke-static {v5, v0, v11, v9, v10}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_93

    move-object v0, v7

    goto :goto_94

    .line 277
    :cond_93
    move-object v0, v10

    .line 272
    :goto_94
    move-object v15, v0

    .line 280
    .local v15, "suffix":Ljava/lang/String;
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    move-object/from16 v16, v0

    .line 281
    .local v16, "candidates":Ljava/util/LinkedHashSet;
    invoke-static {}, Lcom/jichi/ob/api/KeepApi;->access$getKEEP_TYPES$cp()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ae

    move-object/from16 v8, v16

    const/16 v17, 0x1

    .end local v16    # "candidates":Ljava/util/LinkedHashSet;
    .local v8, "candidates":Ljava/util/LinkedHashSet;
    invoke-virtual {v8, v6}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_b2

    .end local v8    # "candidates":Ljava/util/LinkedHashSet;
    .restart local v16    # "candidates":Ljava/util/LinkedHashSet;
    :cond_ae
    move-object/from16 v8, v16

    const/16 v17, 0x1

    .line 282
    .end local v16    # "candidates":Ljava/util/LinkedHashSet;
    .restart local v8    # "candidates":Ljava/util/LinkedHashSet;
    :goto_b2
    if-eqz v15, :cond_b7

    invoke-virtual {v8, v15}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    .line 283
    :cond_b7
    const/16 v16, 0x2

    const/4 v9, 0x4

    new-array v0, v9, [Ljava/lang/String;

    aput-object v14, v0, v11

    aput-object v12, v0, v17

    aput-object v13, v0, v16

    const/16 v18, 0x3

    aput-object v7, v0, v18

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_ce
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v19

    if-eqz v19, :cond_e3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v19

    check-cast v19, Ljava/lang/String;

    move-object/from16 v20, v19

    move-object/from16 v9, v20

    .local v9, "t":Ljava/lang/String;
    invoke-virtual {v8, v9}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    const/4 v9, 0x4

    goto :goto_ce

    .line 285
    .end local v9    # "t":Ljava/lang/String;
    :cond_e3
    const/4 v0, 0x0

    .local v0, "chosenSport":Ljava/lang/Object;
    if-nez v15, :cond_fd

    move-object v9, v6

    check-cast v9, Ljava/lang/CharSequence;

    invoke-interface {v9}, Ljava/lang/CharSequence;->length()I

    move-result v20

    if-nez v20, :cond_f2

    const/16 v20, 0x1

    goto :goto_f4

    :cond_f2
    const/16 v20, 0x0

    :goto_f4
    if-eqz v20, :cond_f9

    .line 786
    const/4 v9, 0x0

    .line 285
    .local v9, "$i$a$-ifEmpty-KeepApi$downloadGpx$2$chosenSport$1":I
    nop

    .end local v9    # "$i$a$-ifEmpty-KeepApi$downloadGpx$2$chosenSport$1":I
    goto :goto_fa

    :cond_f9
    move-object v12, v9

    :goto_fa
    check-cast v12, Ljava/lang/String;

    goto :goto_fe

    :cond_fd
    move-object v12, v15

    .line 286
    .end local v0    # "chosenSport":Ljava/lang/Object;
    .local v12, "chosenSport":Ljava/lang/Object;
    :goto_fe
    const/4 v9, 0x0

    .line 287
    .local v9, "data":Lorg/json/JSONObject;
    invoke-virtual {v8}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const-string v0, "iterator(...)"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_108
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0
    :try_end_10c
    .catch Ljava/lang/Exception; {:try_start_75 .. :try_end_10c} :catch_722

    const-string v10, "Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:78.0) Gecko/20100101 Firefox/78.0"

    move-object/from16 v22, v6

    .end local v6    # "typeHint":Ljava/lang/String;
    .local v22, "typeHint":Ljava/lang/String;
    const-string v6, "User-Agent"

    if-eqz v0, :cond_2ae

    :try_start_114
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v23, v8

    .end local v8    # "candidates":Ljava/util/LinkedHashSet;
    .local v23, "candidates":Ljava/util/LinkedHashSet;
    const-string v8, "next(...)"

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/String;

    move-object v8, v0

    .line 288
    .local v8, "apiType":Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_734

    :goto_129
    goto :goto_148

    :sswitch_12a
    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_131

    goto :goto_129

    .line 291
    :cond_131
    const-string v0, "https://api.gotokeep.com/pd/v3/traininglog"

    goto :goto_14a

    .line 288
    :sswitch_134
    invoke-virtual {v8, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13b

    goto :goto_129

    .line 289
    :cond_13b
    const-string v0, "https://api.gotokeep.com/pd/v3/cyclinglog"

    goto :goto_14a

    .line 288
    :sswitch_13e
    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_145

    goto :goto_129

    .line 290
    :cond_145
    const-string v0, "https://api.gotokeep.com/pd/v3/hikinglog"

    goto :goto_14a

    .line 292
    :goto_148
    const-string v0, "https://api.gotokeep.com/pd/v3/runninglog"

    .line 288
    :goto_14a
    move-object/from16 v24, v0

    .line 294
    .local v24, "logApi":Ljava/lang/String;
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    .line 295
    move-object/from16 v25, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v26, v9

    move-object/from16 v9, v24

    .end local v24    # "logApi":Ljava/lang/String;
    .local v9, "logApi":Ljava/lang/String;
    .local v26, "data":Lorg/json/JSONObject;
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 296
    const-string v7, "Authorization"

    move-object/from16 v24, v11

    iget-object v11, v1, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->$token:Ljava/lang/String;

    move-object/from16 v27, v12

    .end local v12    # "chosenSport":Ljava/lang/Object;
    .local v27, "chosenSport":Ljava/lang/Object;
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v28, v13

    const-string v13, "Bearer "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v7, v11}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 297
    invoke-virtual {v0, v6, v10}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 298
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v0

    .line 299
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 294
    move-object v7, v0

    .line 300
    .local v7, "req":Lokhttp3/Request;
    iget-object v0, v1, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    invoke-static {v0}, Lcom/jichi/ob/api/KeepApi;->access$getClient$p(Lcom/jichi/ob/api/KeepApi;)Lokhttp3/OkHttpClient;

    move-result-object v0

    invoke-virtual {v0, v7}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Ljava/io/Closeable;
    :try_end_1af
    .catch Ljava/lang/Exception; {:try_start_114 .. :try_end_1af} :catch_722

    :try_start_1af
    move-object v0, v11

    check-cast v0, Lokhttp3/Response;

    .local v0, "resp":Lokhttp3/Response;
    const/4 v12, 0x0

    .line 301
    .local v12, "$i$a$-use-KeepApi$downloadGpx$2$2":I
    new-instance v13, Lkotlin/Pair;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v29

    move-object/from16 v30, v0

    .end local v0    # "resp":Lokhttp3/Response;
    .local v30, "resp":Lokhttp3/Response;
    invoke-static/range {v29 .. v29}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual/range {v30 .. v30}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v29
    :try_end_1c3
    .catchall {:try_start_1af .. :try_end_1c3} :catchall_2a4

    if-eqz v29, :cond_1d9

    :try_start_1c5
    invoke-virtual/range {v29 .. v29}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v29
    :try_end_1c9
    .catchall {:try_start_1c5 .. :try_end_1c9} :catchall_1d3

    if-nez v29, :cond_1cc

    goto :goto_1d9

    :cond_1cc
    move-object/from16 v64, v29

    move-object/from16 v29, v7

    move-object/from16 v7, v64

    goto :goto_1dc

    .line 300
    .end local v12    # "$i$a$-use-KeepApi$downloadGpx$2$2":I
    .end local v30    # "resp":Lokhttp3/Response;
    :catchall_1d3
    move-exception v0

    move-object v2, v0

    move-object/from16 v29, v7

    goto/16 :goto_2a8

    .line 301
    .restart local v12    # "$i$a$-use-KeepApi$downloadGpx$2$2":I
    .restart local v30    # "resp":Lokhttp3/Response;
    :cond_1d9
    :goto_1d9
    move-object/from16 v29, v7

    move-object v7, v3

    .end local v7    # "req":Lokhttp3/Request;
    .local v29, "req":Lokhttp3/Request;
    :goto_1dc
    :try_start_1dc
    invoke-direct {v13, v0, v7}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_1df
    .catchall {:try_start_1dc .. :try_end_1df} :catchall_2a1

    .line 300
    .end local v12    # "$i$a$-use-KeepApi$downloadGpx$2$2":I
    .end local v30    # "resp":Lokhttp3/Response;
    const/4 v7, 0x0

    :try_start_1e0
    invoke-static {v11, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    invoke-virtual {v13}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    move v7, v0

    .local v7, "code":I
    invoke-virtual {v13}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    move-object v11, v0

    .line 303
    .local v11, "body":Ljava/lang/String;
    const/16 v0, 0x191

    if-eq v7, v0, :cond_299

    .line 304
    const/16 v0, 0xc8

    if-eq v7, v0, :cond_23c

    .line 305
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Keep \u8be6\u60c5\u63a5\u53e3 "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " \u2192 HTTP "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "\uff0c\u5c1d\u8bd5\u4e0b\u4e00\u63a5\u53e3"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_22b
    .catch Ljava/lang/Exception; {:try_start_1e0 .. :try_end_22b} :catch_722

    .line 306
    move-object/from16 v6, v22

    move-object/from16 v8, v23

    move-object/from16 v11, v24

    move-object/from16 v7, v25

    move-object/from16 v9, v26

    move-object/from16 v12, v27

    move-object/from16 v13, v28

    const/4 v10, 0x0

    goto/16 :goto_108

    .line 308
    :cond_23c
    :try_start_23c
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v11}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_241
    .catch Ljava/lang/Exception; {:try_start_23c .. :try_end_241} :catch_242

    goto :goto_244

    :catch_242
    move-exception v0

    const/4 v0, 0x0

    .line 309
    .local v0, "json":Lorg/json/JSONObject;
    :goto_244
    if-eqz v0, :cond_24d

    :try_start_246
    const-string v12, "data"

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    goto :goto_24e

    :cond_24d
    const/4 v12, 0x0

    .line 311
    .local v12, "d":Lorg/json/JSONObject;
    :goto_24e
    if-eqz v12, :cond_286

    .line 312
    move-object v2, v8

    .line 313
    .end local v27    # "chosenSport":Ljava/lang/Object;
    .local v2, "chosenSport":Ljava/lang/Object;
    move-object v13, v12

    .line 314
    .end local v26    # "data":Lorg/json/JSONObject;
    .local v13, "data":Lorg/json/JSONObject;
    const/16 v14, 0x14

    invoke-static {v5, v14}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v14

    move-object/from16 v30, v0

    .end local v0    # "json":Lorg/json/JSONObject;
    .local v30, "json":Lorg/json/JSONObject;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v24, v2

    .end local v2    # "chosenSport":Ljava/lang/Object;
    .local v24, "chosenSport":Ljava/lang/Object;
    const-string v2, "Keep \u8be6\u60c5\u547d\u4e2d\u63a5\u53e3 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\uff08id="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "\u2026\uff09"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    move-object v9, v13

    move-object/from16 v12, v24

    goto :goto_2b4

    .line 311
    .end local v13    # "data":Lorg/json/JSONObject;
    .end local v24    # "chosenSport":Ljava/lang/Object;
    .end local v30    # "json":Lorg/json/JSONObject;
    .restart local v0    # "json":Lorg/json/JSONObject;
    .restart local v26    # "data":Lorg/json/JSONObject;
    .restart local v27    # "chosenSport":Ljava/lang/Object;
    :cond_286
    move-object/from16 v30, v0

    .end local v0    # "json":Lorg/json/JSONObject;
    .restart local v30    # "json":Lorg/json/JSONObject;
    move-object/from16 v6, v22

    move-object/from16 v8, v23

    move-object/from16 v11, v24

    move-object/from16 v7, v25

    move-object/from16 v9, v26

    move-object/from16 v12, v27

    move-object/from16 v13, v28

    const/4 v10, 0x0

    goto/16 :goto_108

    .line 303
    .end local v12    # "d":Lorg/json/JSONObject;
    .end local v30    # "json":Lorg/json/JSONObject;
    :cond_299
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Keep token \u8fc7\u671f(401)"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "$result":Ljava/lang/Object;
    throw v0
    :try_end_2a1
    .catch Ljava/lang/Exception; {:try_start_246 .. :try_end_2a1} :catch_722

    .line 300
    .end local v7    # "code":I
    .end local v11    # "body":Ljava/lang/String;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_2a1
    move-exception v0

    move-object v2, v0

    goto :goto_2a8

    .end local v29    # "req":Lokhttp3/Request;
    .local v7, "req":Lokhttp3/Request;
    :catchall_2a4
    move-exception v0

    move-object/from16 v29, v7

    move-object v2, v0

    .end local v5    # "id":Ljava/lang/String;
    .end local v7    # "req":Lokhttp3/Request;
    .end local v8    # "apiType":Ljava/lang/String;
    .end local v9    # "logApi":Ljava/lang/String;
    .end local v15    # "suffix":Ljava/lang/String;
    .end local v22    # "typeHint":Ljava/lang/String;
    .end local v23    # "candidates":Ljava/util/LinkedHashSet;
    .end local v26    # "data":Lorg/json/JSONObject;
    .end local v27    # "chosenSport":Ljava/lang/Object;
    .end local p1    # "$result":Ljava/lang/Object;
    :goto_2a8
    :try_start_2a8
    throw v2
    :try_end_2a9
    .catchall {:try_start_2a8 .. :try_end_2a9} :catchall_2a9

    .restart local v5    # "id":Ljava/lang/String;
    .restart local v8    # "apiType":Ljava/lang/String;
    .restart local v9    # "logApi":Ljava/lang/String;
    .restart local v15    # "suffix":Ljava/lang/String;
    .restart local v22    # "typeHint":Ljava/lang/String;
    .restart local v23    # "candidates":Ljava/util/LinkedHashSet;
    .restart local v26    # "data":Lorg/json/JSONObject;
    .restart local v27    # "chosenSport":Ljava/lang/Object;
    .restart local v29    # "req":Lokhttp3/Request;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_2a9
    move-exception v0

    :try_start_2aa
    invoke-static {v11, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "$result":Ljava/lang/Object;
    throw v0

    .line 287
    .end local v23    # "candidates":Ljava/util/LinkedHashSet;
    .end local v26    # "data":Lorg/json/JSONObject;
    .end local v27    # "chosenSport":Ljava/lang/Object;
    .end local v29    # "req":Lokhttp3/Request;
    .local v8, "candidates":Ljava/util/LinkedHashSet;
    .local v9, "data":Lorg/json/JSONObject;
    .local v12, "chosenSport":Ljava/lang/Object;
    .restart local p1    # "$result":Ljava/lang/Object;
    :cond_2ae
    move-object/from16 v23, v8

    move-object/from16 v26, v9

    move-object/from16 v27, v12

    .line 318
    .end local v8    # "candidates":Ljava/util/LinkedHashSet;
    .restart local v23    # "candidates":Ljava/util/LinkedHashSet;
    :goto_2b4
    if-eqz v9, :cond_714

    move-object v2, v9

    .line 319
    .local v2, "detail":Lorg/json/JSONObject;
    const-string v0, "startTime"

    const-wide/16 v7, 0x0

    invoke-virtual {v2, v0, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v26

    move-wide/from16 v13, v26

    .line 322
    .local v13, "startTime":J
    const-string v0, "distance"

    const-wide/16 v7, 0x0

    invoke-virtual {v2, v0, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v29

    move-wide/from16 v26, v29

    .line 323
    .local v26, "metaDistance":D
    const-string v0, "duration"

    const-wide/16 v7, 0x0

    invoke-virtual {v2, v0, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v31

    move-wide/from16 v7, v31

    .line 324
    .local v7, "metaDuration":J
    const-string v0, "calorie"

    move-wide/from16 v31, v7

    const-wide/16 v7, 0x0

    .end local v7    # "metaDuration":J
    .local v31, "metaDuration":J
    invoke-virtual {v2, v0, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v33

    .line 325
    .local v33, "metaCalorie":D
    const-string v0, "totalSteps"

    const-wide/16 v7, 0x0

    invoke-virtual {v2, v0, v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v42

    .line 326
    .local v42, "metaSteps":J
    const-string v0, "accumulativeUpliftedHeight"

    const-wide/16 v7, 0x0

    invoke-virtual {v2, v0, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v44

    .line 327
    .local v44, "metaUplift":D
    const-string v0, "accumulativeClimbingDistance"

    invoke-virtual {v2, v0, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v46

    .line 328
    .local v46, "metaClimbDist":D
    const-string v0, "averagePace"

    const/4 v7, 0x0

    invoke-virtual {v2, v0, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v48

    .line 329
    .local v48, "metaAvgPace":I
    const-string v0, "averageSpeed"

    const-wide/16 v7, 0x0

    invoke-virtual {v2, v0, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v49

    .line 330
    .local v49, "metaAvgSpeed":D
    const-string v0, "heartRate"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    move-object v7, v0

    .line 331
    .local v7, "metaHr":Lorg/json/JSONObject;
    if-eqz v7, :cond_317

    const-string v0, "averageHeartRate"

    const/4 v8, 0x0

    invoke-virtual {v7, v0, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    move/from16 v35, v0

    goto :goto_319

    :cond_317
    const/16 v35, 0x0

    :goto_319
    move/from16 v8, v35

    .line 332
    .local v8, "metaAvgHr":I
    if-eqz v7, :cond_327

    const-string v0, "maxHeartRate"

    const/4 v11, 0x0

    invoke-virtual {v7, v0, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    move/from16 v36, v0

    goto :goto_329

    :cond_327
    const/16 v36, 0x0

    :goto_329
    move/from16 v11, v36

    .line 336
    .local v11, "metaMaxHr":I
    iget-object v0, v1, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    if-eqz v7, :cond_33a

    move-object/from16 v51, v5

    .end local v5    # "id":Ljava/lang/String;
    .local v51, "id":Ljava/lang/String;
    const-string v5, "heartRates"

    invoke-virtual {v7, v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_33d

    goto :goto_33c

    .end local v51    # "id":Ljava/lang/String;
    .restart local v5    # "id":Ljava/lang/String;
    :cond_33a
    move-object/from16 v51, v5

    .end local v5    # "id":Ljava/lang/String;
    .restart local v51    # "id":Ljava/lang/String;
    :goto_33c
    move-object v5, v3

    :cond_33d
    invoke-static {v0, v5}, Lcom/jichi/ob/api/KeepApi;->access$decodeHeartRateCurve(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;)Ljava/util/List;

    move-result-object v38

    .line 337
    .local v38, "hrCurve":Ljava/util/List;
    invoke-interface/range {v38 .. v38}, Ljava/util/List;->size()I

    move-result v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v52, v7

    .end local v7    # "metaHr":Lorg/json/JSONObject;
    .local v52, "metaHr":Lorg/json/JSONObject;
    const-string v7, "Keep \u5fc3\u7387\u66f2\u7ebf: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\u4e2a\u91c7\u6837\u70b9, avgHR="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " maxHR="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 341
    const-string v0, "averageStepFrequency"

    move/from16 v35, v8

    const-wide/16 v7, 0x0

    .end local v8    # "metaAvgHr":I
    .local v35, "metaAvgHr":I
    invoke-virtual {v2, v0, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v40

    move-wide/from16 v7, v40

    .line 342
    .local v7, "avgStepFreq":D
    const-string v0, "stepPoints"

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .line 343
    .local v5, "stepPointsStr":Ljava/lang/String;
    iget-object v0, v1, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {v0, v5, v13, v14}, Lcom/jichi/ob/api/KeepApi;->access$decodeStepPoints(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;J)Ljava/util/List;

    move-result-object v39

    .line 344
    .local v39, "cadenceCurve":Ljava/util/List;
    invoke-interface/range {v39 .. v39}, Ljava/util/List;->size()I

    move-result v0

    move-object/from16 v53, v5

    .end local v5    # "stepPointsStr":Ljava/lang/String;
    .local v53, "stepPointsStr":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v54, v9

    .end local v9    # "data":Lorg/json/JSONObject;
    .local v54, "data":Lorg/json/JSONObject;
    const-string v9, "Keep \u6b65\u9891\u66f2\u7ebf: "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\u4e2a\u91c7\u6837\u70b9, avgStepFreq="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " SPM"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 351
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    .line 352
    .local v0, "points":Ljava/util/List;
    const/4 v5, 0x0

    .line 353
    .local v5, "usedFallback":Z
    const-string v9, "rawDataURL"

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v24, v9

    .line 786
    .local v24, "it":Ljava/lang/String;
    const/16 v25, 0x0

    .line 353
    .local v25, "$i$a$-takeIf-KeepApi$downloadGpx$2$rawUrl$1":I
    invoke-static/range {v24 .. v24}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v30, v24

    check-cast v30, Ljava/lang/CharSequence;

    invoke-static/range {v30 .. v30}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v30

    .end local v24    # "it":Ljava/lang/String;
    .end local v25    # "$i$a$-takeIf-KeepApi$downloadGpx$2$rawUrl$1":I
    if-nez v30, :cond_3d8

    goto :goto_3d9

    :cond_3d8
    const/4 v9, 0x0

    .line 354
    .local v9, "rawUrl":Ljava/lang/String;
    :goto_3d9
    move-object/from16 v24, v0

    .end local v0    # "points":Ljava/util/List;
    .local v24, "points":Ljava/util/List;
    const-string v0, "geoPoints"

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v25, v0

    .line 786
    .local v25, "it":Ljava/lang/String;
    const/16 v30, 0x0

    .line 354
    .local v30, "$i$a$-takeIf-KeepApi$downloadGpx$2$geo$1":I
    invoke-static/range {v25 .. v25}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v36, v25

    check-cast v36, Ljava/lang/CharSequence;

    invoke-static/range {v36 .. v36}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v36
    :try_end_3f0
    .catch Ljava/lang/Exception; {:try_start_2aa .. :try_end_3f0} :catch_722

    .end local v25    # "it":Ljava/lang/String;
    .end local v30    # "$i$a$-takeIf-KeepApi$downloadGpx$2$geo$1":I
    if-nez v36, :cond_3f3

    goto :goto_3f4

    :cond_3f3
    const/4 v0, 0x0

    :goto_3f4
    move-object/from16 v55, v0

    .line 357
    .local v55, "geo":Ljava/lang/String;
    const-string v0, "\u70b9\uff08"

    if-eqz v55, :cond_446

    .line 358
    move/from16 v25, v5

    .end local v5    # "usedFallback":Z
    .local v25, "usedFallback":Z
    :try_start_3fc
    iget-object v5, v1, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    move-wide/from16 v40, v7

    move-object/from16 v7, v55

    .end local v55    # "geo":Ljava/lang/String;
    .local v7, "geo":Ljava/lang/String;
    .local v40, "avgStepFreq":D
    invoke-static {v5, v7}, Lcom/jichi/ob/api/KeepApi;->access$decodeGeoPoints(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;)Ljava/util/List;

    move-result-object v5

    .line 359
    .end local v24    # "points":Ljava/util/List;
    .local v5, "points":Ljava/util/List;
    move-object v8, v5

    check-cast v8, Ljava/util/Collection;

    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_43c

    .line 360
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v8

    move-object/from16 v24, v5

    .end local v5    # "points":Ljava/util/List;
    .restart local v24    # "points":Ljava/util/List;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v55, v7

    .end local v7    # "geo":Ljava/lang/String;
    .restart local v55    # "geo":Ljava/lang/String;
    const-string v7, "Keep geoPoints \u89e3\u7801\u6210\u529f: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u5b8c\u6574\u8f68\u8ff9\uff09"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_445

    .line 362
    .end local v24    # "points":Ljava/util/List;
    .end local v55    # "geo":Ljava/lang/String;
    .restart local v5    # "points":Ljava/util/List;
    .restart local v7    # "geo":Ljava/lang/String;
    :cond_43c
    move-object/from16 v24, v5

    move-object/from16 v55, v7

    .end local v5    # "points":Ljava/util/List;
    .end local v7    # "geo":Ljava/lang/String;
    .restart local v24    # "points":Ljava/util/List;
    .restart local v55    # "geo":Ljava/lang/String;
    const-string v5, "Keep geoPoints \u89e3\u7801\u5931\u8d25\uff0c\u5c1d\u8bd5 rawDataURL \u515c\u5e95"

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_445
    goto :goto_44a

    .line 357
    .end local v25    # "usedFallback":Z
    .end local v40    # "avgStepFreq":D
    .local v5, "usedFallback":Z
    .local v7, "avgStepFreq":D
    :cond_446
    move/from16 v25, v5

    move-wide/from16 v40, v7

    .line 366
    .end local v5    # "usedFallback":Z
    .end local v7    # "avgStepFreq":D
    .restart local v25    # "usedFallback":Z
    .restart local v40    # "avgStepFreq":D
    :goto_44a
    invoke-interface/range {v24 .. v24}, Ljava/util/List;->isEmpty()Z

    move-result v5
    :try_end_44e
    .catch Ljava/lang/Exception; {:try_start_3fc .. :try_end_44e} :catch_722

    if-eqz v5, :cond_539

    if-eqz v9, :cond_539

    .line 367
    nop

    .line 368
    :try_start_453
    new-instance v5, Lokhttp3/Request$Builder;

    invoke-direct {v5}, Lokhttp3/Request$Builder;-><init>()V

    invoke-virtual {v5, v9}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v5

    invoke-virtual {v5, v6, v10}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v5

    invoke-virtual {v5}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v5

    invoke-virtual {v5}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v5

    .line 369
    .local v5, "rawReq":Lokhttp3/Request;
    iget-object v6, v1, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    invoke-static {v6}, Lcom/jichi/ob/api/KeepApi;->access$getClient$p(Lcom/jichi/ob/api/KeepApi;)Lokhttp3/OkHttpClient;

    move-result-object v6

    invoke-virtual {v6, v5}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v6

    invoke-interface {v6}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v6

    check-cast v6, Ljava/io/Closeable;
    :try_end_478
    .catch Ljava/lang/Exception; {:try_start_453 .. :try_end_478} :catch_51e

    :try_start_478
    move-object v7, v6

    check-cast v7, Lokhttp3/Response;

    .local v7, "resp":Lokhttp3/Response;
    const/4 v8, 0x0

    .line 370
    .local v8, "$i$a$-use-KeepApi$downloadGpx$2$rawText$1":I
    invoke-virtual {v7}, Lokhttp3/Response;->isSuccessful()Z

    move-result v10
    :try_end_480
    .catchall {:try_start_478 .. :try_end_480} :catchall_514

    if-eqz v10, :cond_4e0

    .line 371
    :try_start_482
    invoke-virtual {v7}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v10

    if-eqz v10, :cond_4d3

    invoke-virtual {v10}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v10
    :try_end_48c
    .catchall {:try_start_482 .. :try_end_48c} :catchall_4db

    if-eqz v10, :cond_4d3

    .line 369
    .end local v7    # "resp":Lokhttp3/Response;
    .end local v8    # "$i$a$-use-KeepApi$downloadGpx$2$rawText$1":I
    const/4 v7, 0x0

    :try_start_48f
    invoke-static {v6, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 373
    .local v10, "rawText":Ljava/lang/String;
    iget-object v6, v1, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    invoke-static {v6, v10}, Lcom/jichi/ob/api/KeepApi;->access$decodeRunmap(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    move-object/from16 v24, v6

    .line 374
    move-object/from16 v6, v24

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_4cd

    .line 375
    invoke-interface/range {v24 .. v24}, Ljava/util/List;->size()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Keep rawDataURL \u8f68\u8ff9\u89e3\u7801\u6210\u529f: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, "\uff09"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4d2

    .line 377
    :cond_4cd
    const-string v0, "Keep rawDataURL \u89e3\u7801\u4e3a\u7a7a\uff0c\u8d70 region \u515c\u5e95"

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4d2
    .catch Ljava/lang/Exception; {:try_start_48f .. :try_end_4d2} :catch_51e

    .end local v5    # "rawReq":Lokhttp3/Request;
    .end local v10    # "rawText":Ljava/lang/String;
    :goto_4d2
    goto :goto_539

    .line 371
    .restart local v5    # "rawReq":Lokhttp3/Request;
    .restart local v7    # "resp":Lokhttp3/Response;
    .restart local v8    # "$i$a$-use-KeepApi$downloadGpx$2$rawText$1":I
    :cond_4d3
    :try_start_4d3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v10, "Keep \u8f68\u8ff9\u83b7\u53d6\u5931\u8d25"

    invoke-direct {v0, v10}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v2    # "detail":Lorg/json/JSONObject;
    .end local v5    # "rawReq":Lokhttp3/Request;
    .end local v9    # "rawUrl":Ljava/lang/String;
    .end local v11    # "metaMaxHr":I
    .end local v12    # "chosenSport":Ljava/lang/Object;
    .end local v13    # "startTime":J
    .end local v15    # "suffix":Ljava/lang/String;
    .end local v22    # "typeHint":Ljava/lang/String;
    .end local v23    # "candidates":Ljava/util/LinkedHashSet;
    .end local v24    # "points":Ljava/util/List;
    .end local v25    # "usedFallback":Z
    .end local v26    # "metaDistance":D
    .end local v31    # "metaDuration":J
    .end local v33    # "metaCalorie":D
    .end local v35    # "metaAvgHr":I
    .end local v38    # "hrCurve":Ljava/util/List;
    .end local v39    # "cadenceCurve":Ljava/util/List;
    .end local v40    # "avgStepFreq":D
    .end local v42    # "metaSteps":J
    .end local v44    # "metaUplift":D
    .end local v46    # "metaClimbDist":D
    .end local v48    # "metaAvgPace":I
    .end local v49    # "metaAvgSpeed":D
    .end local v51    # "id":Ljava/lang/String;
    .end local v52    # "metaHr":Lorg/json/JSONObject;
    .end local v53    # "stepPointsStr":Ljava/lang/String;
    .end local v54    # "data":Lorg/json/JSONObject;
    .end local v55    # "geo":Ljava/lang/String;
    .end local p1    # "$result":Ljava/lang/Object;
    throw v0
    :try_end_4db
    .catchall {:try_start_4d3 .. :try_end_4db} :catchall_4db

    .line 369
    .end local v7    # "resp":Lokhttp3/Response;
    .end local v8    # "$i$a$-use-KeepApi$downloadGpx$2$rawText$1":I
    .restart local v2    # "detail":Lorg/json/JSONObject;
    .restart local v5    # "rawReq":Lokhttp3/Request;
    .restart local v9    # "rawUrl":Ljava/lang/String;
    .restart local v11    # "metaMaxHr":I
    .restart local v12    # "chosenSport":Ljava/lang/Object;
    .restart local v13    # "startTime":J
    .restart local v15    # "suffix":Ljava/lang/String;
    .restart local v22    # "typeHint":Ljava/lang/String;
    .restart local v23    # "candidates":Ljava/util/LinkedHashSet;
    .restart local v24    # "points":Ljava/util/List;
    .restart local v25    # "usedFallback":Z
    .restart local v26    # "metaDistance":D
    .restart local v31    # "metaDuration":J
    .restart local v33    # "metaCalorie":D
    .restart local v35    # "metaAvgHr":I
    .restart local v38    # "hrCurve":Ljava/util/List;
    .restart local v39    # "cadenceCurve":Ljava/util/List;
    .restart local v40    # "avgStepFreq":D
    .restart local v42    # "metaSteps":J
    .restart local v44    # "metaUplift":D
    .restart local v46    # "metaClimbDist":D
    .restart local v48    # "metaAvgPace":I
    .restart local v49    # "metaAvgSpeed":D
    .restart local v51    # "id":Ljava/lang/String;
    .restart local v52    # "metaHr":Lorg/json/JSONObject;
    .restart local v53    # "stepPointsStr":Ljava/lang/String;
    .restart local v54    # "data":Lorg/json/JSONObject;
    .restart local v55    # "geo":Ljava/lang/String;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_4db
    move-exception v0

    move-object/from16 v21, v5

    move-object v5, v0

    goto :goto_518

    .line 370
    .restart local v7    # "resp":Lokhttp3/Response;
    .restart local v8    # "$i$a$-use-KeepApi$downloadGpx$2$rawText$1":I
    :cond_4e0
    :try_start_4e0
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {v7}, Lokhttp3/Response;->code()I

    move-result v10
    :try_end_4e6
    .catchall {:try_start_4e0 .. :try_end_4e6} :catchall_514

    move-object/from16 v21, v5

    .end local v5    # "rawReq":Lokhttp3/Request;
    .local v21, "rawReq":Lokhttp3/Request;
    :try_start_4e8
    invoke-virtual {v7}, Lokhttp3/Response;->message()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v30, v7

    .end local v7    # "resp":Lokhttp3/Response;
    .local v30, "resp":Lokhttp3/Response;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v36, v8

    .end local v8    # "$i$a$-use-KeepApi$downloadGpx$2$rawText$1":I
    .local v36, "$i$a$-use-KeepApi$downloadGpx$2$rawText$1":I
    const-string v8, "HTTP "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v2    # "detail":Lorg/json/JSONObject;
    .end local v9    # "rawUrl":Ljava/lang/String;
    .end local v11    # "metaMaxHr":I
    .end local v12    # "chosenSport":Ljava/lang/Object;
    .end local v13    # "startTime":J
    .end local v15    # "suffix":Ljava/lang/String;
    .end local v21    # "rawReq":Lokhttp3/Request;
    .end local v22    # "typeHint":Ljava/lang/String;
    .end local v23    # "candidates":Ljava/util/LinkedHashSet;
    .end local v24    # "points":Ljava/util/List;
    .end local v25    # "usedFallback":Z
    .end local v26    # "metaDistance":D
    .end local v31    # "metaDuration":J
    .end local v33    # "metaCalorie":D
    .end local v35    # "metaAvgHr":I
    .end local v38    # "hrCurve":Ljava/util/List;
    .end local v39    # "cadenceCurve":Ljava/util/List;
    .end local v40    # "avgStepFreq":D
    .end local v42    # "metaSteps":J
    .end local v44    # "metaUplift":D
    .end local v46    # "metaClimbDist":D
    .end local v48    # "metaAvgPace":I
    .end local v49    # "metaAvgSpeed":D
    .end local v51    # "id":Ljava/lang/String;
    .end local v52    # "metaHr":Lorg/json/JSONObject;
    .end local v53    # "stepPointsStr":Ljava/lang/String;
    .end local v54    # "data":Lorg/json/JSONObject;
    .end local v55    # "geo":Ljava/lang/String;
    .end local p1    # "$result":Ljava/lang/Object;
    throw v0
    :try_end_511
    .catchall {:try_start_4e8 .. :try_end_511} :catchall_511

    .line 369
    .end local v30    # "resp":Lokhttp3/Response;
    .end local v36    # "$i$a$-use-KeepApi$downloadGpx$2$rawText$1":I
    .restart local v2    # "detail":Lorg/json/JSONObject;
    .restart local v9    # "rawUrl":Ljava/lang/String;
    .restart local v11    # "metaMaxHr":I
    .restart local v12    # "chosenSport":Ljava/lang/Object;
    .restart local v13    # "startTime":J
    .restart local v15    # "suffix":Ljava/lang/String;
    .restart local v21    # "rawReq":Lokhttp3/Request;
    .restart local v22    # "typeHint":Ljava/lang/String;
    .restart local v23    # "candidates":Ljava/util/LinkedHashSet;
    .restart local v24    # "points":Ljava/util/List;
    .restart local v25    # "usedFallback":Z
    .restart local v26    # "metaDistance":D
    .restart local v31    # "metaDuration":J
    .restart local v33    # "metaCalorie":D
    .restart local v35    # "metaAvgHr":I
    .restart local v38    # "hrCurve":Ljava/util/List;
    .restart local v39    # "cadenceCurve":Ljava/util/List;
    .restart local v40    # "avgStepFreq":D
    .restart local v42    # "metaSteps":J
    .restart local v44    # "metaUplift":D
    .restart local v46    # "metaClimbDist":D
    .restart local v48    # "metaAvgPace":I
    .restart local v49    # "metaAvgSpeed":D
    .restart local v51    # "id":Ljava/lang/String;
    .restart local v52    # "metaHr":Lorg/json/JSONObject;
    .restart local v53    # "stepPointsStr":Ljava/lang/String;
    .restart local v54    # "data":Lorg/json/JSONObject;
    .restart local v55    # "geo":Ljava/lang/String;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_511
    move-exception v0

    move-object v5, v0

    goto :goto_518

    .end local v21    # "rawReq":Lokhttp3/Request;
    .restart local v5    # "rawReq":Lokhttp3/Request;
    :catchall_514
    move-exception v0

    move-object/from16 v21, v5

    move-object v5, v0

    .end local v2    # "detail":Lorg/json/JSONObject;
    .end local v5    # "rawReq":Lokhttp3/Request;
    .end local v9    # "rawUrl":Ljava/lang/String;
    .end local v11    # "metaMaxHr":I
    .end local v12    # "chosenSport":Ljava/lang/Object;
    .end local v13    # "startTime":J
    .end local v15    # "suffix":Ljava/lang/String;
    .end local v22    # "typeHint":Ljava/lang/String;
    .end local v23    # "candidates":Ljava/util/LinkedHashSet;
    .end local v24    # "points":Ljava/util/List;
    .end local v25    # "usedFallback":Z
    .end local v26    # "metaDistance":D
    .end local v31    # "metaDuration":J
    .end local v33    # "metaCalorie":D
    .end local v35    # "metaAvgHr":I
    .end local v38    # "hrCurve":Ljava/util/List;
    .end local v39    # "cadenceCurve":Ljava/util/List;
    .end local v40    # "avgStepFreq":D
    .end local v42    # "metaSteps":J
    .end local v44    # "metaUplift":D
    .end local v46    # "metaClimbDist":D
    .end local v48    # "metaAvgPace":I
    .end local v49    # "metaAvgSpeed":D
    .end local v51    # "id":Ljava/lang/String;
    .end local v52    # "metaHr":Lorg/json/JSONObject;
    .end local v53    # "stepPointsStr":Ljava/lang/String;
    .end local v54    # "data":Lorg/json/JSONObject;
    .end local v55    # "geo":Ljava/lang/String;
    .end local p1    # "$result":Ljava/lang/Object;
    :goto_518
    :try_start_518
    throw v5
    :try_end_519
    .catchall {:try_start_518 .. :try_end_519} :catchall_519

    .restart local v2    # "detail":Lorg/json/JSONObject;
    .restart local v9    # "rawUrl":Ljava/lang/String;
    .restart local v11    # "metaMaxHr":I
    .restart local v12    # "chosenSport":Ljava/lang/Object;
    .restart local v13    # "startTime":J
    .restart local v15    # "suffix":Ljava/lang/String;
    .restart local v21    # "rawReq":Lokhttp3/Request;
    .restart local v22    # "typeHint":Ljava/lang/String;
    .restart local v23    # "candidates":Ljava/util/LinkedHashSet;
    .restart local v24    # "points":Ljava/util/List;
    .restart local v25    # "usedFallback":Z
    .restart local v26    # "metaDistance":D
    .restart local v31    # "metaDuration":J
    .restart local v33    # "metaCalorie":D
    .restart local v35    # "metaAvgHr":I
    .restart local v38    # "hrCurve":Ljava/util/List;
    .restart local v39    # "cadenceCurve":Ljava/util/List;
    .restart local v40    # "avgStepFreq":D
    .restart local v42    # "metaSteps":J
    .restart local v44    # "metaUplift":D
    .restart local v46    # "metaClimbDist":D
    .restart local v48    # "metaAvgPace":I
    .restart local v49    # "metaAvgSpeed":D
    .restart local v51    # "id":Ljava/lang/String;
    .restart local v52    # "metaHr":Lorg/json/JSONObject;
    .restart local v53    # "stepPointsStr":Ljava/lang/String;
    .restart local v54    # "data":Lorg/json/JSONObject;
    .restart local v55    # "geo":Ljava/lang/String;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_519
    move-exception v0

    :try_start_51a
    invoke-static {v6, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "detail":Lorg/json/JSONObject;
    .end local v9    # "rawUrl":Ljava/lang/String;
    .end local v11    # "metaMaxHr":I
    .end local v12    # "chosenSport":Ljava/lang/Object;
    .end local v13    # "startTime":J
    .end local v15    # "suffix":Ljava/lang/String;
    .end local v22    # "typeHint":Ljava/lang/String;
    .end local v23    # "candidates":Ljava/util/LinkedHashSet;
    .end local v24    # "points":Ljava/util/List;
    .end local v25    # "usedFallback":Z
    .end local v26    # "metaDistance":D
    .end local v31    # "metaDuration":J
    .end local v33    # "metaCalorie":D
    .end local v35    # "metaAvgHr":I
    .end local v38    # "hrCurve":Ljava/util/List;
    .end local v39    # "cadenceCurve":Ljava/util/List;
    .end local v40    # "avgStepFreq":D
    .end local v42    # "metaSteps":J
    .end local v44    # "metaUplift":D
    .end local v46    # "metaClimbDist":D
    .end local v48    # "metaAvgPace":I
    .end local v49    # "metaAvgSpeed":D
    .end local v51    # "id":Ljava/lang/String;
    .end local v52    # "metaHr":Lorg/json/JSONObject;
    .end local v53    # "stepPointsStr":Ljava/lang/String;
    .end local v54    # "data":Lorg/json/JSONObject;
    .end local v55    # "geo":Ljava/lang/String;
    .end local p1    # "$result":Ljava/lang/Object;
    throw v0
    :try_end_51e
    .catch Ljava/lang/Exception; {:try_start_51a .. :try_end_51e} :catch_51e

    .line 379
    .end local v21    # "rawReq":Lokhttp3/Request;
    .restart local v2    # "detail":Lorg/json/JSONObject;
    .restart local v9    # "rawUrl":Ljava/lang/String;
    .restart local v11    # "metaMaxHr":I
    .restart local v12    # "chosenSport":Ljava/lang/Object;
    .restart local v13    # "startTime":J
    .restart local v15    # "suffix":Ljava/lang/String;
    .restart local v22    # "typeHint":Ljava/lang/String;
    .restart local v23    # "candidates":Ljava/util/LinkedHashSet;
    .restart local v24    # "points":Ljava/util/List;
    .restart local v25    # "usedFallback":Z
    .restart local v26    # "metaDistance":D
    .restart local v31    # "metaDuration":J
    .restart local v33    # "metaCalorie":D
    .restart local v35    # "metaAvgHr":I
    .restart local v38    # "hrCurve":Ljava/util/List;
    .restart local v39    # "cadenceCurve":Ljava/util/List;
    .restart local v40    # "avgStepFreq":D
    .restart local v42    # "metaSteps":J
    .restart local v44    # "metaUplift":D
    .restart local v46    # "metaClimbDist":D
    .restart local v48    # "metaAvgPace":I
    .restart local v49    # "metaAvgSpeed":D
    .restart local v51    # "id":Ljava/lang/String;
    .restart local v52    # "metaHr":Lorg/json/JSONObject;
    .restart local v53    # "stepPointsStr":Ljava/lang/String;
    .restart local v54    # "data":Lorg/json/JSONObject;
    .restart local v55    # "geo":Ljava/lang/String;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catch_51e
    move-exception v0

    .line 380
    .local v0, "e":Ljava/lang/Exception;
    :try_start_51f
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Keep rawDataURL \u8f68\u8ff9\u83b7\u53d6\u5931\u8d25\uff0c\u8d70 region \u515c\u5e95: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 383
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_539
    :goto_539
    invoke-interface/range {v24 .. v24}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_56f

    if-nez v55, :cond_56f

    if-nez v9, :cond_56f

    .line 384
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Keep \u65e0 rawDataURL \u4e14\u65e0 geoPoints\uff0c\u8d70\u5143\u6570\u636e+region \u515c\u5e95: distance="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v5, v26

    .end local v26    # "metaDistance":D
    .local v5, "metaDistance":D
    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v7, "m duration="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-wide/from16 v7, v31

    .end local v31    # "metaDuration":J
    .local v7, "metaDuration":J
    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v10, "s"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 385
    const/4 v0, 0x1

    .end local v25    # "usedFallback":Z
    .local v0, "usedFallback":Z
    goto :goto_575

    .line 383
    .end local v0    # "usedFallback":Z
    .end local v5    # "metaDistance":D
    .end local v7    # "metaDuration":J
    .restart local v25    # "usedFallback":Z
    .restart local v26    # "metaDistance":D
    .restart local v31    # "metaDuration":J
    :cond_56f
    move-wide/from16 v5, v26

    move-wide/from16 v7, v31

    .line 387
    .end local v26    # "metaDistance":D
    .end local v31    # "metaDuration":J
    .restart local v5    # "metaDistance":D
    .restart local v7    # "metaDuration":J
    move/from16 v0, v25

    .end local v25    # "usedFallback":Z
    .restart local v0    # "usedFallback":Z
    :goto_575
    invoke-interface/range {v24 .. v24}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_57c

    const/4 v0, 0x1

    .line 389
    :cond_57c
    invoke-interface/range {v24 .. v24}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_5de

    .line 390
    const/4 v0, 0x1

    .line 391
    const-string v10, "region"

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    .line 392
    .local v10, "region":Lorg/json/JSONObject;
    if-eqz v10, :cond_598

    move/from16 v21, v0

    .end local v0    # "usedFallback":Z
    .local v21, "usedFallback":Z
    const-string v0, "latitude"

    move-wide/from16 v25, v5

    const-wide/16 v5, 0x0

    .end local v5    # "metaDistance":D
    .local v25, "metaDistance":D
    invoke-virtual {v10, v0, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v30

    goto :goto_59e

    .end local v21    # "usedFallback":Z
    .end local v25    # "metaDistance":D
    .restart local v0    # "usedFallback":Z
    .restart local v5    # "metaDistance":D
    :cond_598
    move/from16 v21, v0

    move-wide/from16 v25, v5

    .end local v0    # "usedFallback":Z
    .end local v5    # "metaDistance":D
    .restart local v21    # "usedFallback":Z
    .restart local v25    # "metaDistance":D
    const-wide/16 v30, 0x0

    .line 393
    .local v30, "cLat":D
    :goto_59e
    if-eqz v10, :cond_5a9

    const-string v0, "longitude"

    const-wide/16 v5, 0x0

    invoke-virtual {v10, v0, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v36

    goto :goto_5ab

    :cond_5a9
    const-wide/16 v36, 0x0

    .line 394
    .local v36, "cLon":D
    :goto_5ab
    const-wide/16 v28, 0x0

    cmpg-double v0, v30, v28

    if-nez v0, :cond_5b3

    const/4 v0, 0x1

    goto :goto_5b4

    :cond_5b3
    const/4 v0, 0x0

    :goto_5b4
    if-eqz v0, :cond_5c3

    cmpg-double v0, v36, v28

    if-nez v0, :cond_5bc

    const/4 v0, 0x1

    goto :goto_5bd

    :cond_5bc
    const/4 v0, 0x0

    :goto_5bd
    if-nez v0, :cond_5c0

    goto :goto_5c3

    :cond_5c0
    move/from16 v0, v21

    goto :goto_5e0

    .line 395
    :cond_5c3
    :goto_5c3
    long-to-double v5, v13

    move-wide/from16 v27, v5

    const/4 v5, 0x4

    new-array v0, v5, [D

    const/16 v20, 0x0

    aput-wide v30, v0, v20

    aput-wide v36, v0, v17

    aput-wide v27, v0, v16

    const-wide/high16 v5, 0x7ff8000000000000L    # Double.NaN

    aput-wide v5, v0, v18

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    move-object/from16 v24, v0

    move/from16 v0, v21

    goto :goto_5e0

    .line 389
    .end local v10    # "region":Lorg/json/JSONObject;
    .end local v21    # "usedFallback":Z
    .end local v25    # "metaDistance":D
    .end local v30    # "cLat":D
    .end local v36    # "cLon":D
    .restart local v0    # "usedFallback":Z
    .restart local v5    # "metaDistance":D
    :cond_5de
    move-wide/from16 v25, v5

    .line 401
    .end local v5    # "metaDistance":D
    .restart local v25    # "metaDistance":D
    :goto_5e0
    move-object/from16 v5, v24

    check-cast v5, Ljava/util/Collection;

    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_6bb

    .line 402
    move-object/from16 v5, v24

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 787
    .local v6, "$i$f$map":I
    new-instance v10, Ljava/util/ArrayList;

    move/from16 v21, v0

    .end local v0    # "usedFallback":Z
    .restart local v21    # "usedFallback":Z
    const/16 v0, 0xa

    invoke-static {v5, v0}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v0

    invoke-direct {v10, v0}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v10, Ljava/util/Collection;

    .local v10, "destination$iv$iv":Ljava/util/Collection;
    move-object v0, v5

    .local v0, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/16 v27, 0x0

    .line 788
    .local v27, "$i$f$mapTo":I
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v28

    :goto_605
    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->hasNext()Z

    move-result v29

    if-eqz v29, :cond_65c

    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v29

    .line 789
    .local v29, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v30, v29

    check-cast v30, [D

    .local v30, "p":[D
    const/16 v31, 0x0

    .line 403
    .local v31, "$i$a$-map-KeepApi$downloadGpx$2$converted$1":I
    move-object/from16 v32, v0

    .end local v0    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v32, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    sget-object v0, Lcom/jichi/ob/util/FitGcj02Fixer;->INSTANCE:Lcom/jichi/ob/util/FitGcj02Fixer;

    move-object/from16 v36, v5

    move/from16 v37, v6

    const/16 v20, 0x0

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    .local v36, "$this$map$iv":Ljava/lang/Iterable;
    .local v37, "$i$f$map":I
    aget-wide v5, v30, v20

    move-wide/from16 v56, v7

    .end local v7    # "metaDuration":J
    .local v56, "metaDuration":J
    aget-wide v7, v30, v17

    invoke-virtual {v0, v5, v6, v7, v8}, Lcom/jichi/ob/util/FitGcj02Fixer;->gcj02ToWgs84(DD)Lkotlin/Pair;

    move-result-object v0

    invoke-virtual {v0}, Lkotlin/Pair;->component1()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v5

    .local v5, "lat":D
    invoke-virtual {v0}, Lkotlin/Pair;->component2()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    .line 404
    .local v7, "lon":D
    aget-wide v58, v30, v16

    aget-wide v60, v30, v18

    move-wide/from16 v62, v5

    const/4 v5, 0x4

    .end local v5    # "lat":D
    .local v62, "lat":D
    new-array v0, v5, [D

    const/16 v20, 0x0

    aput-wide v62, v0, v20

    aput-wide v7, v0, v17

    aput-wide v58, v0, v16

    aput-wide v60, v0, v18

    .line 789
    .end local v7    # "lon":D
    .end local v30    # "p":[D
    .end local v31    # "$i$a$-map-KeepApi$downloadGpx$2$converted$1":I
    .end local v62    # "lat":D
    invoke-interface {v10, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, v32

    move-object/from16 v5, v36

    move/from16 v6, v37

    move-wide/from16 v7, v56

    goto :goto_605

    .line 790
    .end local v29    # "item$iv$iv":Ljava/lang/Object;
    .end local v32    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v36    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v37    # "$i$f$map":I
    .end local v56    # "metaDuration":J
    .restart local v0    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    .restart local v6    # "$i$f$map":I
    .local v7, "metaDuration":J
    :cond_65c
    move-object/from16 v32, v0

    move-object/from16 v36, v5

    move/from16 v37, v6

    move-wide/from16 v56, v7

    .end local v0    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    .end local v7    # "metaDuration":J
    .end local v10    # "destination$iv$iv":Ljava/util/Collection;
    .end local v27    # "$i$f$mapTo":I
    .restart local v36    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v37    # "$i$f$map":I
    .restart local v56    # "metaDuration":J
    move-object v0, v10

    check-cast v0, Ljava/util/List;

    .line 787
    nop

    .line 402
    .end local v36    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v37    # "$i$f$map":I
    nop

    .line 406
    .local v0, "converted":Ljava/util/List;
    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->firstOrNull(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [D

    .line 407
    .local v5, "sample":[D
    if-eqz v5, :cond_6b2

    .line 408
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    const/16 v20, 0x0

    aget-wide v7, v5, v20

    move-object/from16 v16, v9

    .end local v9    # "rawUrl":Ljava/lang/String;
    .local v16, "rawUrl":Ljava/lang/String;
    aget-wide v9, v5, v17

    move-object/from16 v17, v0

    .end local v0    # "converted":Ljava/util/List;
    .local v17, "converted":Ljava/util/List;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v5

    .end local v5    # "sample":[D
    .local v18, "sample":[D
    const-string v5, "Keep GCJ-02\u2192WGS-84 \u5750\u6807\u8f6c\u6362: "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "\u70b9, \u9996\u70b9("

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7, v8}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ","

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ")"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6b8

    .line 407
    .end local v16    # "rawUrl":Ljava/lang/String;
    .end local v17    # "converted":Ljava/util/List;
    .end local v18    # "sample":[D
    .restart local v0    # "converted":Ljava/util/List;
    .restart local v5    # "sample":[D
    .restart local v9    # "rawUrl":Ljava/lang/String;
    :cond_6b2
    move-object/from16 v17, v0

    move-object/from16 v18, v5

    move-object/from16 v16, v9

    .line 410
    .end local v0    # "converted":Ljava/util/List;
    .end local v5    # "sample":[D
    .end local v9    # "rawUrl":Ljava/lang/String;
    .restart local v16    # "rawUrl":Ljava/lang/String;
    .restart local v17    # "converted":Ljava/util/List;
    .restart local v18    # "sample":[D
    :goto_6b8
    move-object/from16 v24, v17

    goto :goto_6c1

    .line 401
    .end local v16    # "rawUrl":Ljava/lang/String;
    .end local v17    # "converted":Ljava/util/List;
    .end local v18    # "sample":[D
    .end local v21    # "usedFallback":Z
    .end local v56    # "metaDuration":J
    .local v0, "usedFallback":Z
    .restart local v7    # "metaDuration":J
    .restart local v9    # "rawUrl":Ljava/lang/String;
    :cond_6bb
    move/from16 v21, v0

    move-wide/from16 v56, v7

    move-object/from16 v16, v9

    .line 417
    .end local v0    # "usedFallback":Z
    .end local v7    # "metaDuration":J
    .end local v9    # "rawUrl":Ljava/lang/String;
    .restart local v16    # "rawUrl":Ljava/lang/String;
    .restart local v21    # "usedFallback":Z
    .restart local v56    # "metaDuration":J
    :goto_6c1
    const-string v0, "dataType"

    invoke-virtual {v2, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6d1

    .line 786
    const/4 v0, 0x0

    .line 417
    .local v0, "$i$a$-ifBlank-KeepApi$downloadGpx$2$detailDataType$1":I
    move-object v0, v12

    .end local v0    # "$i$a$-ifBlank-KeepApi$downloadGpx$2$detailDataType$1":I
    :cond_6d1
    move-object/from16 v37, v0

    check-cast v37, Ljava/lang/String;

    .line 418
    .local v37, "detailDataType":Ljava/lang/String;
    iget-object v0, v1, Lcom/jichi/ob/api/KeepApi$downloadGpx$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    .line 419
    invoke-static/range {v37 .. v37}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 420
    nop

    .line 421
    nop

    .line 418
    move/from16 v36, v11

    move-object/from16 v28, v12

    move-wide/from16 v29, v25

    move-wide/from16 v31, v56

    move-wide/from16 v26, v13

    move-object/from16 v25, v24

    move-object/from16 v24, v0

    .end local v11    # "metaMaxHr":I
    .end local v12    # "chosenSport":Ljava/lang/Object;
    .end local v13    # "startTime":J
    .end local v24    # "points":Ljava/util/List;
    .end local v56    # "metaDuration":J
    .local v25, "points":Ljava/util/List;
    .local v26, "startTime":J
    .local v28, "chosenSport":Ljava/lang/Object;
    .local v29, "metaDistance":D
    .local v31, "metaDuration":J
    .local v36, "metaMaxHr":I
    invoke-static/range {v24 .. v50}, Lcom/jichi/ob/api/KeepApi;->access$buildGpx(Lcom/jichi/ob/api/KeepApi;Ljava/util/List;JLjava/lang/String;DJDIILjava/lang/String;Ljava/util/List;Ljava/util/List;DJDDID)[B

    move-result-object v0

    move-wide/from16 v5, v29

    .line 423
    .end local v29    # "metaDistance":D
    .local v0, "gpx":[B
    .local v5, "metaDistance":D
    if-eqz v21, :cond_712

    .line 424
    invoke-interface/range {v25 .. v25}, Ljava/util/List;->size()I

    move-result v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Keep \u65e0\u8f68\u8ff9\uff0c\u4f7f\u7528 region \u5750\u6807\u515c\u5e95\u4e0a\u4f20("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, "\u70b9)"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 426
    :cond_712
    nop

    .line 430
    .end local v0    # "gpx":[B
    .end local v2    # "detail":Lorg/json/JSONObject;
    .end local v5    # "metaDistance":D
    .end local v15    # "suffix":Ljava/lang/String;
    .end local v16    # "rawUrl":Ljava/lang/String;
    .end local v21    # "usedFallback":Z
    .end local v22    # "typeHint":Ljava/lang/String;
    .end local v23    # "candidates":Ljava/util/LinkedHashSet;
    .end local v25    # "points":Ljava/util/List;
    .end local v26    # "startTime":J
    .end local v28    # "chosenSport":Ljava/lang/Object;
    .end local v31    # "metaDuration":J
    .end local v33    # "metaCalorie":D
    .end local v35    # "metaAvgHr":I
    .end local v36    # "metaMaxHr":I
    .end local v37    # "detailDataType":Ljava/lang/String;
    .end local v38    # "hrCurve":Ljava/util/List;
    .end local v39    # "cadenceCurve":Ljava/util/List;
    .end local v40    # "avgStepFreq":D
    .end local v42    # "metaSteps":J
    .end local v44    # "metaUplift":D
    .end local v46    # "metaClimbDist":D
    .end local v48    # "metaAvgPace":I
    .end local v49    # "metaAvgSpeed":D
    .end local v51    # "id":Ljava/lang/String;
    .end local v52    # "metaHr":Lorg/json/JSONObject;
    .end local v53    # "stepPointsStr":Ljava/lang/String;
    .end local v54    # "data":Lorg/json/JSONObject;
    .end local v55    # "geo":Ljava/lang/String;
    return-object v0

    .line 318
    .local v5, "id":Ljava/lang/String;
    .local v9, "data":Lorg/json/JSONObject;
    .restart local v12    # "chosenSport":Ljava/lang/Object;
    .restart local v15    # "suffix":Ljava/lang/String;
    .restart local v22    # "typeHint":Ljava/lang/String;
    .restart local v23    # "candidates":Ljava/util/LinkedHashSet;
    :cond_714
    move-object/from16 v51, v5

    move-object/from16 v54, v9

    move-object/from16 v28, v12

    .end local v5    # "id":Ljava/lang/String;
    .end local v9    # "data":Lorg/json/JSONObject;
    .end local v12    # "chosenSport":Ljava/lang/Object;
    .restart local v28    # "chosenSport":Ljava/lang/Object;
    .restart local v51    # "id":Ljava/lang/String;
    .restart local v54    # "data":Lorg/json/JSONObject;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Keep \u8be6\u60c5\u89e3\u6790\u5931\u8d25(\u6240\u6709\u63a5\u53e3\u5747\u65e0data)"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "$result":Ljava/lang/Object;
    throw v0
    :try_end_722
    .catch Ljava/lang/Exception; {:try_start_51f .. :try_end_722} :catch_722

    .line 427
    .end local v15    # "suffix":Ljava/lang/String;
    .end local v22    # "typeHint":Ljava/lang/String;
    .end local v23    # "candidates":Ljava/util/LinkedHashSet;
    .end local v28    # "chosenSport":Ljava/lang/Object;
    .end local v51    # "id":Ljava/lang/String;
    .end local v54    # "data":Lorg/json/JSONObject;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catch_722
    move-exception v0

    .line 428
    .local v0, "e":Ljava/lang/Exception;
    const-string v2, "Keep downloadGpx error"

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v4, v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 429
    goto :goto_72d

    :goto_72c
    throw v0

    :goto_72d
    goto :goto_72c

    :pswitch_data_72e
    .packed-switch 0x0
        :pswitch_1a
    .end packed-switch

    :sswitch_data_734
    .sparse-switch
        -0x488e1fe8 -> :sswitch_13e
        0x49291423 -> :sswitch_134
        0x4c1008da -> :sswitch_12a
    .end sparse-switch
.end method
