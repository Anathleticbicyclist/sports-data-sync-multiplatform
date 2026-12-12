.class final Lcom/jichi/ob/api/KeepApi$login$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "KeepApi.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jichi/ob/api/KeepApi;->login(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "-",
        "Lcom/jichi/ob/api/KeepApi$LoginResult;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nKeepApi.kt\nKotlin\n*S Kotlin\n*F\n+ 1 KeepApi.kt\ncom/jichi/ob/api/KeepApi$login$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,785:1\n1#2:786\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0004\u0018\u00010\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Lcom/jichi/ob/api/KeepApi$LoginResult;",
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
    c = "com.jichi.ob.api.KeepApi$login$2"
    f = "KeepApi.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $mobile:Ljava/lang/String;

.field final synthetic $password:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Lcom/jichi/ob/api/KeepApi;


# direct methods
.method constructor <init>(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/jichi/ob/api/KeepApi;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/jichi/ob/api/KeepApi$login$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/jichi/ob/api/KeepApi$login$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    iput-object p2, p0, Lcom/jichi/ob/api/KeepApi$login$2;->$mobile:Ljava/lang/String;

    iput-object p3, p0, Lcom/jichi/ob/api/KeepApi$login$2;->$password:Ljava/lang/String;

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

    new-instance v0, Lcom/jichi/ob/api/KeepApi$login$2;

    iget-object v1, p0, Lcom/jichi/ob/api/KeepApi$login$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    iget-object v2, p0, Lcom/jichi/ob/api/KeepApi$login$2;->$mobile:Ljava/lang/String;

    iget-object v3, p0, Lcom/jichi/ob/api/KeepApi$login$2;->$password:Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/jichi/ob/api/KeepApi$login$2;-><init>(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/jichi/ob/api/KeepApi$login$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "-",
            "Lcom/jichi/ob/api/KeepApi$LoginResult;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/jichi/ob/api/KeepApi$login$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/jichi/ob/api/KeepApi$login$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/jichi/ob/api/KeepApi$login$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16
    .param p1, "$result"    # Ljava/lang/Object;

    const-string v0, "application/x-www-form-urlencoded;charset=utf-8"

    const-string v1, "KeepApi"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 66
    iget v2, p0, Lcom/jichi/ob/api/KeepApi$login$2;->label:I

    packed-switch v2, :pswitch_data_158

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_14
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 67
    nop

    .line 68
    const/4 v2, 0x0

    :try_start_19
    iget-object v3, p0, Lcom/jichi/ob/api/KeepApi$login$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    iget-object v4, p0, Lcom/jichi/ob/api/KeepApi$login$2;->$mobile:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/jichi/ob/api/KeepApi;->access$setLastMobile$p(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;)V

    .line 69
    iget-object v3, p0, Lcom/jichi/ob/api/KeepApi$login$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    iget-object v4, p0, Lcom/jichi/ob/api/KeepApi$login$2;->$password:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/jichi/ob/api/KeepApi;->access$setLastPassword$p(Lcom/jichi/ob/api/KeepApi;Ljava/lang/String;)V

    .line 70
    iget-object v3, p0, Lcom/jichi/ob/api/KeepApi$login$2;->$mobile:Ljava/lang/String;

    invoke-static {v3}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/jichi/ob/api/KeepApi$login$2;->$password:Ljava/lang/String;

    invoke-static {v4}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mobile="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "&password="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 71
    .local v3, "body":Ljava/lang/String;
    new-instance v4, Lokhttp3/Request$Builder;

    invoke-direct {v4}, Lokhttp3/Request$Builder;-><init>()V

    .line 72
    const-string v5, "https://api.gotokeep.com/v1.1/users/login"

    invoke-virtual {v4, v5}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    .line 73
    const-string v5, "Content-Type"

    invoke-virtual {v4, v5, v0}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    .line 74
    const-string v5, "User-Agent"

    const-string v6, "Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:78.0) Gecko/20100101 Firefox/78.0"

    invoke-virtual {v4, v5, v6}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v4

    .line 75
    sget-object v5, Lokhttp3/RequestBody;->Companion:Lokhttp3/RequestBody$Companion;

    sget-object v6, Lokhttp3/MediaType;->Companion:Lokhttp3/MediaType$Companion;

    invoke-virtual {v6, v0}, Lokhttp3/MediaType$Companion;->get(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    invoke-virtual {v5, v3, v0}, Lokhttp3/RequestBody$Companion;->create(Ljava/lang/String;Lokhttp3/MediaType;)Lokhttp3/RequestBody;

    move-result-object v0

    invoke-virtual {v4, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 76
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 71
    nop

    .line 77
    .local v0, "req":Lokhttp3/Request;
    iget-object v4, p0, Lcom/jichi/ob/api/KeepApi$login$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    invoke-static {v4}, Lcom/jichi/ob/api/KeepApi;->access$getClient$p(Lcom/jichi/ob/api/KeepApi;)Lokhttp3/OkHttpClient;

    move-result-object v4

    invoke-virtual {v4, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v4

    invoke-interface {v4}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v4

    check-cast v4, Ljava/io/Closeable;
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_8e} :catch_14c

    :try_start_8e
    move-object v5, v4

    check-cast v5, Lokhttp3/Response;

    .local v5, "resp":Lokhttp3/Response;
    const/4 v6, 0x0

    .line 78
    .local v6, "$i$a$-use-KeepApi$login$2$1":I
    invoke-virtual {v5}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v7

    if-eqz v7, :cond_141

    invoke-virtual {v7}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_a0

    goto/16 :goto_141

    .line 79
    .local v7, "respBody":Ljava/lang/String;
    :cond_a0
    invoke-virtual {v5}, Lokhttp3/Response;->code()I

    move-result v8

    const/16 v9, 0xc8

    if-eq v8, v9, :cond_d7

    .line 80
    invoke-virtual {v5}, Lokhttp3/Response;->code()I

    move-result v8

    const/16 v9, 0x96

    invoke-static {v7, v9}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Keep login HTTP "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v10, ": "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d2
    .catchall {:try_start_8e .. :try_end_d2} :catchall_145

    .line 81
    nop

    .end local v5    # "resp":Lokhttp3/Response;
    .end local v6    # "$i$a$-use-KeepApi$login$2$1":I
    .end local v7    # "respBody":Ljava/lang/String;
    :try_start_d3
    invoke-static {v4, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_d6
    .catch Ljava/lang/Exception; {:try_start_d3 .. :try_end_d6} :catch_14c

    return-object v2

    .line 83
    .restart local v5    # "resp":Lokhttp3/Response;
    .restart local v6    # "$i$a$-use-KeepApi$login$2$1":I
    .restart local v7    # "respBody":Ljava/lang/String;
    :cond_d7
    :try_start_d7
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8, v7}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_dc
    .catch Ljava/lang/Exception; {:try_start_d7 .. :try_end_dc} :catch_dd
    .catchall {:try_start_d7 .. :try_end_dc} :catchall_145

    goto :goto_df

    :catch_dd
    move-exception v8

    move-object v8, v2

    :goto_df
    if-nez v8, :cond_e5

    .end local v5    # "resp":Lokhttp3/Response;
    .end local v6    # "$i$a$-use-KeepApi$login$2$1":I
    .end local v7    # "respBody":Ljava/lang/String;
    :try_start_e1
    invoke-static {v4, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_e4
    .catch Ljava/lang/Exception; {:try_start_e1 .. :try_end_e4} :catch_14c

    return-object v2

    .line 84
    .restart local v5    # "resp":Lokhttp3/Response;
    .restart local v6    # "$i$a$-use-KeepApi$login$2$1":I
    .restart local v7    # "respBody":Ljava/lang/String;
    .local v8, "json":Lorg/json/JSONObject;
    :cond_e5
    :try_start_e5
    const-string v9, "ok"

    const/4 v10, 0x0

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v9

    if-nez v9, :cond_10f

    .line 85
    const-string v9, "text"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Keep login failed: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v1, v9}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_10a
    .catchall {:try_start_e5 .. :try_end_10a} :catchall_145

    .line 86
    nop

    .end local v5    # "resp":Lokhttp3/Response;
    .end local v6    # "$i$a$-use-KeepApi$login$2$1":I
    .end local v7    # "respBody":Ljava/lang/String;
    .end local v8    # "json":Lorg/json/JSONObject;
    :try_start_10b
    invoke-static {v4, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_10e
    .catch Ljava/lang/Exception; {:try_start_10b .. :try_end_10e} :catch_14c

    return-object v2

    .line 88
    .restart local v5    # "resp":Lokhttp3/Response;
    .restart local v6    # "$i$a$-use-KeepApi$login$2$1":I
    .restart local v7    # "respBody":Ljava/lang/String;
    .restart local v8    # "json":Lorg/json/JSONObject;
    :cond_10f
    :try_start_10f
    const-string v9, "data"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9
    :try_end_115
    .catchall {:try_start_10f .. :try_end_115} :catchall_145

    if-nez v9, :cond_11b

    .end local v5    # "resp":Lokhttp3/Response;
    .end local v6    # "$i$a$-use-KeepApi$login$2$1":I
    .end local v7    # "respBody":Ljava/lang/String;
    .end local v8    # "json":Lorg/json/JSONObject;
    :try_start_117
    invoke-static {v4, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_11a
    .catch Ljava/lang/Exception; {:try_start_117 .. :try_end_11a} :catch_14c

    return-object v2

    .line 89
    .restart local v5    # "resp":Lokhttp3/Response;
    .restart local v6    # "$i$a$-use-KeepApi$login$2$1":I
    .restart local v7    # "respBody":Ljava/lang/String;
    .restart local v8    # "json":Lorg/json/JSONObject;
    .local v9, "data":Lorg/json/JSONObject;
    :cond_11b
    :try_start_11b
    const-string v10, "token"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object v11, v10

    .line 786
    .local v11, "it":Ljava/lang/String;
    const/4 v12, 0x0

    .line 89
    .local v12, "$i$a$-takeIf-KeepApi$login$2$1$token$1":I
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v13, v11

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v13
    :try_end_12d
    .catchall {:try_start_11b .. :try_end_12d} :catchall_145

    .end local v11    # "it":Ljava/lang/String;
    .end local v12    # "$i$a$-takeIf-KeepApi$login$2$1$token$1":I
    if-nez v13, :cond_130

    goto :goto_131

    :cond_130
    move-object v10, v2

    :goto_131
    if-nez v10, :cond_137

    .end local v5    # "resp":Lokhttp3/Response;
    .end local v6    # "$i$a$-use-KeepApi$login$2$1":I
    .end local v7    # "respBody":Ljava/lang/String;
    .end local v8    # "json":Lorg/json/JSONObject;
    .end local v9    # "data":Lorg/json/JSONObject;
    :try_start_133
    invoke-static {v4, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_136
    .catch Ljava/lang/Exception; {:try_start_133 .. :try_end_136} :catch_14c

    return-object v2

    .line 90
    .restart local v5    # "resp":Lokhttp3/Response;
    .restart local v6    # "$i$a$-use-KeepApi$login$2$1":I
    .restart local v7    # "respBody":Ljava/lang/String;
    .restart local v8    # "json":Lorg/json/JSONObject;
    .restart local v9    # "data":Lorg/json/JSONObject;
    .local v10, "token":Ljava/lang/String;
    :cond_137
    :try_start_137
    new-instance v11, Lcom/jichi/ob/api/KeepApi$LoginResult;

    invoke-direct {v11, v10}, Lcom/jichi/ob/api/KeepApi$LoginResult;-><init>(Ljava/lang/String;)V
    :try_end_13c
    .catchall {:try_start_137 .. :try_end_13c} :catchall_145

    .line 77
    .end local v5    # "resp":Lokhttp3/Response;
    .end local v6    # "$i$a$-use-KeepApi$login$2$1":I
    .end local v7    # "respBody":Ljava/lang/String;
    .end local v8    # "json":Lorg/json/JSONObject;
    .end local v9    # "data":Lorg/json/JSONObject;
    .end local v10    # "token":Ljava/lang/String;
    :try_start_13c
    invoke-static {v4, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v0    # "req":Lokhttp3/Request;
    .end local v3    # "body":Ljava/lang/String;
    move-object v2, v11

    goto :goto_156

    .line 78
    .restart local v0    # "req":Lokhttp3/Request;
    .restart local v3    # "body":Ljava/lang/String;
    :cond_141
    :goto_141
    invoke-static {v4, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_144
    .catch Ljava/lang/Exception; {:try_start_13c .. :try_end_144} :catch_14c

    return-object v2

    .line 77
    :catchall_145
    move-exception v5

    .end local v0    # "req":Lokhttp3/Request;
    .end local v3    # "body":Ljava/lang/String;
    .end local p1    # "$result":Ljava/lang/Object;
    :try_start_146
    throw v5
    :try_end_147
    .catchall {:try_start_146 .. :try_end_147} :catchall_147

    .restart local v0    # "req":Lokhttp3/Request;
    .restart local v3    # "body":Ljava/lang/String;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_147
    move-exception v6

    :try_start_148
    invoke-static {v4, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "$result":Ljava/lang/Object;
    throw v6
    :try_end_14c
    .catch Ljava/lang/Exception; {:try_start_148 .. :try_end_14c} :catch_14c

    .line 92
    .end local v0    # "req":Lokhttp3/Request;
    .end local v3    # "body":Ljava/lang/String;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catch_14c
    move-exception v0

    .line 93
    .local v0, "e":Ljava/lang/Exception;
    const-string v3, "Keep login error"

    move-object v4, v0

    check-cast v4, Ljava/lang/Throwable;

    invoke-static {v1, v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 94
    nop

    .line 95
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_156
    return-object v2

    nop

    :pswitch_data_158
    .packed-switch 0x0
        :pswitch_14
    .end packed-switch
.end method
