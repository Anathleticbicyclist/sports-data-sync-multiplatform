.class final Lcom/jichi/ob/api/KeepApi$getActivities$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "KeepApi.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jichi/ob/api/KeepApi;->getActivities(Ljava/lang/String;IILkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
        "Ljava/util/List<",
        "+",
        "Lcom/jichi/ob/model/ActivityRecord;",
        ">;>;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nKeepApi.kt\nKotlin\n*S Kotlin\n*F\n+ 1 KeepApi.kt\ncom/jichi/ob/api/KeepApi$getActivities$2\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,785:1\n1#2:786\n1669#3,8:787\n1068#3:795\n*S KotlinDebug\n*F\n+ 1 KeepApi.kt\ncom/jichi/ob/api/KeepApi$getActivities$2\n*L\n238#1:787,8\n239#1:795\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u0008\u0012\u0004\u0012\u00020\u00020\u0001*\u00020\u0003H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lcom/jichi/ob/model/ActivityRecord;",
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
    c = "com.jichi.ob.api.KeepApi$getActivities$2"
    f = "KeepApi.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $limit:I

.field final synthetic $skip:I

.field final synthetic $token:Ljava/lang/String;

.field label:I

.field final synthetic this$0:Lcom/jichi/ob/api/KeepApi;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/jichi/ob/api/KeepApi;IILkotlin/coroutines/Continuation;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/jichi/ob/api/KeepApi;",
            "II",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/jichi/ob/api/KeepApi$getActivities$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/jichi/ob/api/KeepApi$getActivities$2;->$token:Ljava/lang/String;

    iput-object p2, p0, Lcom/jichi/ob/api/KeepApi$getActivities$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    iput p3, p0, Lcom/jichi/ob/api/KeepApi$getActivities$2;->$skip:I

    iput p4, p0, Lcom/jichi/ob/api/KeepApi$getActivities$2;->$limit:I

    const/4 v0, 0x2

    invoke-direct {p0, v0, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 9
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

    new-instance v0, Lcom/jichi/ob/api/KeepApi$getActivities$2;

    iget-object v1, p0, Lcom/jichi/ob/api/KeepApi$getActivities$2;->$token:Ljava/lang/String;

    iget-object v2, p0, Lcom/jichi/ob/api/KeepApi$getActivities$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    iget v3, p0, Lcom/jichi/ob/api/KeepApi$getActivities$2;->$skip:I

    iget v4, p0, Lcom/jichi/ob/api/KeepApi$getActivities$2;->$limit:I

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/jichi/ob/api/KeepApi$getActivities$2;-><init>(Ljava/lang/String;Lcom/jichi/ob/api/KeepApi;IILkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/jichi/ob/api/KeepApi$getActivities$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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
            "Ljava/util/List<",
            "Lcom/jichi/ob/model/ActivityRecord;",
            ">;>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/jichi/ob/api/KeepApi$getActivities$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    check-cast v0, Lcom/jichi/ob/api/KeepApi$getActivities$2;

    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {v0, v1}, Lcom/jichi/ob/api/KeepApi$getActivities$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 47
    .param p1, "$result"    # Ljava/lang/Object;

    move-object/from16 v1, p0

    const-string v2, "training"

    const-string v3, "hiking"

    const-string v4, "cycling"

    const-string v5, "running"

    const-string v6, "KeepApi"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 148
    iget v0, v1, Lcom/jichi/ob/api/KeepApi$getActivities$2;->label:I

    packed-switch v0, :pswitch_data_51e

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_1c
    invoke-static/range {p1 .. p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 149
    nop

    .line 150
    :try_start_20
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    move-object v7, v0

    .line 151
    .local v7, "out":Ljava/util/List;
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    check-cast v0, Ljava/util/List;

    move-object v8, v0

    .line 152
    .local v8, "failures":Ljava/util/List;
    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v9, 0x0

    aput-object v5, v0, v9

    const/4 v9, 0x1

    aput-object v4, v0, v9

    const/4 v10, 0x2

    aput-object v3, v0, v10

    const/4 v10, 0x3

    aput-object v2, v0, v10

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_47
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_442

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_53} :catch_511

    move-object v12, v0

    .line 156
    .local v12, "type":Ljava/lang/String;
    const-wide/16 v13, 0x0

    .line 157
    .local v13, "lastDate":J
    const/4 v0, 0x0

    move-wide v14, v13

    move v13, v0

    .line 158
    .local v13, "pages":I
    .local v14, "lastDate":J
    :goto_59
    const/16 v0, 0x3c

    if-ge v13, v0, :cond_432

    .line 160
    const/4 v0, 0x0

    .line 161
    .local v0, "attempt":I
    const/16 v16, 0x0

    .line 162
    .local v16, "code":I
    const-string v17, ""

    move-object/from16 v18, v17

    move-object/from16 v19, v18

    move/from16 v18, v16

    move/from16 v16, v0

    .line 163
    .end local v0    # "attempt":I
    .local v16, "attempt":I
    .local v18, "code":I
    .local v19, "body":Ljava/lang/String;
    :goto_6a
    nop

    .line 164
    :try_start_6b
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    .line 165
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "https://api.gotokeep.com/pd/v3/stats/detail?dateUnit=all&type="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "&lastDate="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v0, v9}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 166
    const-string v9, "Authorization"

    iget-object v10, v1, Lcom/jichi/ob/api/KeepApi$getActivities$2;->$token:Ljava/lang/String;

    move-object/from16 v20, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v21, v13

    .end local v13    # "pages":I
    .local v21, "pages":I
    const-string v13, "Bearer "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v9, v10}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 167
    const-string v9, "User-Agent"

    const-string v10, "Mozilla/5.0 (X11; Ubuntu; Linux x86_64; rv:78.0) Gecko/20100101 Firefox/78.0"

    invoke-virtual {v0, v9, v10}, Lokhttp3/Request$Builder;->addHeader(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 168
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->get()Lokhttp3/Request$Builder;

    move-result-object v0

    .line 169
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 164
    move-object v9, v0

    .line 170
    .local v9, "req":Lokhttp3/Request;
    iget-object v0, v1, Lcom/jichi/ob/api/KeepApi$getActivities$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    invoke-static {v0}, Lcom/jichi/ob/api/KeepApi;->access$getClient$p(Lcom/jichi/ob/api/KeepApi;)Lokhttp3/OkHttpClient;

    move-result-object v0

    invoke-virtual {v0, v9}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Ljava/io/Closeable;
    :try_end_d2
    .catch Ljava/lang/Exception; {:try_start_6b .. :try_end_d2} :catch_511

    :try_start_d2
    move-object v0, v10

    check-cast v0, Lokhttp3/Response;

    .local v0, "r":Lokhttp3/Response;
    const/4 v11, 0x0

    .line 171
    .local v11, "$i$a$-use-KeepApi$getActivities$2$resp$1":I
    new-instance v13, Lkotlin/Pair;

    invoke-virtual {v0}, Lokhttp3/Response;->code()I

    move-result v22

    move-object/from16 v23, v0

    .end local v0    # "r":Lokhttp3/Response;
    .local v23, "r":Lokhttp3/Response;
    invoke-static/range {v22 .. v22}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual/range {v23 .. v23}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v22
    :try_end_e6
    .catchall {:try_start_d2 .. :try_end_e6} :catchall_426

    if-eqz v22, :cond_fe

    :try_start_e8
    invoke-virtual/range {v22 .. v22}, Lokhttp3/ResponseBody;->string()Ljava/lang/String;

    move-result-object v22
    :try_end_ec
    .catchall {:try_start_e8 .. :try_end_ec} :catchall_f6

    if-nez v22, :cond_ef

    goto :goto_fe

    :cond_ef
    move-object/from16 v44, v22

    move-object/from16 v22, v9

    move-object/from16 v9, v44

    goto :goto_102

    .line 170
    .end local v11    # "$i$a$-use-KeepApi$getActivities$2$resp$1":I
    .end local v23    # "r":Lokhttp3/Response;
    :catchall_f6
    move-exception v0

    move-object v2, v0

    move-object/from16 v22, v9

    move-wide/from16 v25, v14

    goto/16 :goto_42c

    .line 171
    .restart local v11    # "$i$a$-use-KeepApi$getActivities$2$resp$1":I
    .restart local v23    # "r":Lokhttp3/Response;
    :cond_fe
    :goto_fe
    move-object/from16 v22, v9

    move-object/from16 v9, v17

    .end local v9    # "req":Lokhttp3/Request;
    .local v22, "req":Lokhttp3/Request;
    :goto_102
    :try_start_102
    invoke-direct {v13, v0, v9}, Lkotlin/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_105
    .catchall {:try_start_102 .. :try_end_105} :catchall_421

    .line 170
    .end local v11    # "$i$a$-use-KeepApi$getActivities$2$resp$1":I
    .end local v23    # "r":Lokhttp3/Response;
    const/4 v9, 0x0

    :try_start_106
    invoke-static {v10, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 173
    .local v13, "resp":Lkotlin/Pair;
    invoke-virtual {v13}, Lkotlin/Pair;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    move v10, v0

    .line 174
    .end local v18    # "code":I
    .local v10, "code":I
    invoke-virtual {v13}, Lkotlin/Pair;->getSecond()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_11a
    .catch Ljava/lang/Exception; {:try_start_106 .. :try_end_11a} :catch_511

    move-object v11, v0

    .line 175
    .end local v19    # "body":Ljava/lang/String;
    .local v11, "body":Ljava/lang/String;
    const-string v0, "Keep list HTTP "

    sparse-switch v10, :sswitch_data_524

    .line 183
    move-object/from16 v24, v13

    move-wide/from16 v25, v14

    .end local v13    # "resp":Lkotlin/Pair;
    .end local v14    # "lastDate":J
    .local v24, "resp":Lkotlin/Pair;
    .local v25, "lastDate":J
    goto :goto_177

    .line 176
    .end local v24    # "resp":Lkotlin/Pair;
    .end local v25    # "lastDate":J
    .restart local v13    # "resp":Lkotlin/Pair;
    .restart local v14    # "lastDate":J
    :sswitch_125
    add-int/lit8 v9, v16, 0x1

    .line 177
    .end local v16    # "attempt":I
    .local v9, "attempt":I
    move-object/from16 v24, v13

    const/4 v13, 0x3

    .end local v13    # "resp":Lkotlin/Pair;
    .restart local v24    # "resp":Lkotlin/Pair;
    if-gt v9, v13, :cond_173

    .line 178
    const-wide/16 v18, 0x3e8

    move-wide/from16 v25, v14

    .end local v14    # "lastDate":J
    .restart local v25    # "lastDate":J
    shl-long v13, v18, v9

    .line 179
    .local v13, "wait":J
    :try_start_132
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, "\uff0c"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, "ms \u540e\u9000\u907f\u91cd\u8bd5("

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v15, "/3)"

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    invoke-static {v13, v14}, Ljava/lang/Thread;->sleep(J)V

    .line 181
    move/from16 v16, v9

    move/from16 v18, v10

    move-object/from16 v19, v11

    move-object/from16 v11, v20

    move/from16 v13, v21

    move-wide/from16 v14, v25

    const/4 v9, 0x1

    const/4 v10, 0x3

    goto/16 :goto_6a

    .line 177
    .end local v13    # "wait":J
    .end local v25    # "lastDate":J
    .restart local v14    # "lastDate":J
    :cond_173
    move-wide/from16 v25, v14

    .end local v14    # "lastDate":J
    .restart local v25    # "lastDate":J
    move/from16 v16, v9

    .line 185
    .end local v9    # "attempt":I
    .end local v22    # "req":Lokhttp3/Request;
    .end local v24    # "resp":Lkotlin/Pair;
    .restart local v16    # "attempt":I
    :goto_177
    const/16 v9, 0x191

    if-eq v10, v9, :cond_415

    .line 186
    const/16 v9, 0xc8

    if-eq v10, v9, :cond_1c3

    .line 187
    const/16 v9, 0x78

    invoke-static {v11, v9}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v13, ": "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v9, ": HTTP"

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1bd
    .catch Ljava/lang/Exception; {:try_start_132 .. :try_end_1bd} :catch_511

    .line 189
    move-object/from16 v11, v20

    const/4 v9, 0x1

    const/4 v10, 0x3

    goto/16 :goto_47

    .line 191
    :cond_1c3
    :try_start_1c3
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, v11}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1c8
    .catch Ljava/lang/Exception; {:try_start_1c3 .. :try_end_1c8} :catch_1c9

    goto :goto_1cb

    :catch_1c9
    move-exception v0

    const/4 v0, 0x0

    .line 192
    .local v0, "json":Lorg/json/JSONObject;
    :goto_1cb
    if-nez v0, :cond_1e9

    .line 193
    :try_start_1cd
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v13, ": \u54cd\u5e94\u89e3\u6790\u5931\u8d25"

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 194
    move-object/from16 v11, v20

    const/4 v9, 0x1

    const/4 v10, 0x3

    goto/16 :goto_47

    .line 196
    :cond_1e9
    const-string v9, "data"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 197
    .local v9, "data":Lorg/json/JSONObject;
    if-eqz v9, :cond_1f8

    const-string v13, "records"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    goto :goto_1f9

    :cond_1f8
    const/4 v13, 0x0

    .line 198
    .local v13, "records":Lorg/json/JSONArray;
    :goto_1f9
    if-eqz v9, :cond_3e5

    if-nez v13, :cond_20d

    move-object/from16 v22, v0

    move-object/from16 v39, v2

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move/from16 v17, v10

    move-object/from16 v18, v11

    move-object/from16 v42, v13

    goto/16 :goto_3f3

    .line 202
    :cond_20d
    const/4 v14, 0x0

    .local v14, "i":I
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v15

    :goto_212
    move/from16 v17, v10

    move-object/from16 v18, v11

    .end local v10    # "code":I
    .end local v11    # "body":Ljava/lang/String;
    .local v17, "code":I
    .local v18, "body":Ljava/lang/String;
    if-ge v14, v15, :cond_3a8

    .line 203
    invoke-virtual {v13, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v19

    if-nez v19, :cond_22c

    move-object/from16 v22, v0

    move-object/from16 v39, v2

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move-object/from16 v42, v13

    move/from16 v43, v14

    goto/16 :goto_396

    :cond_22c
    move-object/from16 v22, v19

    .line 204
    .local v22, "rec":Lorg/json/JSONObject;
    const-string v10, "logs"

    move-object/from16 v11, v22

    .end local v22    # "rec":Lorg/json/JSONObject;
    .local v11, "rec":Lorg/json/JSONObject;
    invoke-virtual {v11, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    if-nez v10, :cond_246

    move-object/from16 v22, v0

    move-object/from16 v39, v2

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move-object/from16 v42, v13

    move/from16 v43, v14

    goto/16 :goto_396

    .line 206
    .local v10, "logs":Lorg/json/JSONArray;
    :cond_246
    const/16 v19, 0x0

    move-object/from16 v22, v0

    .end local v0    # "json":Lorg/json/JSONObject;
    .local v19, "j":I
    .local v22, "json":Lorg/json/JSONObject;
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v0

    move-object/from16 v24, v11

    move/from16 v11, v19

    .end local v19    # "j":I
    .local v11, "j":I
    .local v24, "rec":Lorg/json/JSONObject;
    :goto_252
    if-ge v11, v0, :cond_38a

    .line 207
    move/from16 v19, v0

    invoke-virtual {v10, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_36c

    move-object/from16 v27, v10

    .end local v10    # "logs":Lorg/json/JSONArray;
    .local v27, "logs":Lorg/json/JSONArray;
    const-string v10, "stats"

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_272

    move-object/from16 v39, v2

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move-object/from16 v42, v13

    move/from16 v43, v14

    goto/16 :goto_378

    .line 208
    .local v0, "stats":Lorg/json/JSONObject;
    :cond_272
    const-string v10, "id"

    invoke-virtual {v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move-object/from16 v28, v10

    .line 786
    .local v28, "it":Ljava/lang/String;
    const/16 v29, 0x0

    .line 208
    .local v29, "$i$a$-takeIf-KeepApi$getActivities$2$id$1":I
    invoke-static/range {v28 .. v28}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v30, v28

    check-cast v30, Ljava/lang/CharSequence;

    invoke-static/range {v30 .. v30}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v30

    .end local v28    # "it":Ljava/lang/String;
    .end local v29    # "$i$a$-takeIf-KeepApi$getActivities$2$id$1":I
    if-nez v30, :cond_28a

    goto :goto_28b

    :cond_28a
    const/4 v10, 0x0

    :goto_28b
    if-nez v10, :cond_299

    move-object/from16 v39, v2

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move-object/from16 v42, v13

    move/from16 v43, v14

    goto/16 :goto_378

    .line 209
    .local v10, "id":Ljava/lang/String;
    :cond_299
    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v28
    :try_end_29d
    .catch Ljava/lang/Exception; {:try_start_1cd .. :try_end_29d} :catch_511

    const-string v29, "\u8fd0\u52a8"

    sparse-switch v28, :sswitch_data_52e

    move-object/from16 v39, v2

    goto/16 :goto_2ff

    :sswitch_2a6
    :try_start_2a6
    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v28

    if-nez v28, :cond_2ad

    goto :goto_2c9

    .line 210
    :cond_2ad
    const-string v29, "\u8dd1\u6b65"

    move-object/from16 v39, v2

    move-object/from16 v30, v29

    goto/16 :goto_311

    .line 209
    :sswitch_2b5
    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v28

    if-nez v28, :cond_2bc

    goto :goto_2c9

    .line 213
    :cond_2bc
    const-string v29, "\u8bad\u7ec3"

    move-object/from16 v39, v2

    move-object/from16 v30, v29

    goto :goto_311

    .line 209
    :sswitch_2c3
    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v28

    if-nez v28, :cond_2cc

    :goto_2c9
    move-object/from16 v39, v2

    goto :goto_2ff

    .line 211
    :cond_2cc
    const-string v29, "\u9a91\u884c"

    move-object/from16 v39, v2

    move-object/from16 v30, v29

    goto :goto_311

    .line 209
    :sswitch_2d3
    move-object/from16 v39, v2

    const-string v2, "other"

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2de

    goto :goto_2f9

    .line 215
    :cond_2de
    move-object/from16 v30, v29

    goto :goto_311

    .line 209
    :sswitch_2e1
    move-object/from16 v39, v2

    const-string v2, "swimming"

    invoke-virtual {v12, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2ec

    goto :goto_2f9

    .line 214
    :cond_2ec
    const-string v29, "\u6e38\u6cf3"

    move-object/from16 v30, v29

    goto :goto_311

    .line 209
    :sswitch_2f1
    move-object/from16 v39, v2

    invoke-virtual {v12, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2fa

    :goto_2f9
    goto :goto_2ff

    .line 212
    :cond_2fa
    const-string v29, "\u5f92\u6b65"

    move-object/from16 v30, v29

    goto :goto_311

    .line 216
    :goto_2ff
    move-object v2, v12

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v28

    if-eqz v28, :cond_30b

    .line 786
    const/4 v2, 0x0

    .line 216
    .local v2, "$i$a$-ifBlank-KeepApi$getActivities$2$title$1":I
    nop

    .end local v2    # "$i$a$-ifBlank-KeepApi$getActivities$2$title$1":I
    goto :goto_30d

    :cond_30b
    move-object/from16 v29, v2

    :goto_30d
    check-cast v29, Ljava/lang/String;

    move-object/from16 v30, v29

    .line 209
    :goto_311
    nop

    .line 218
    .local v30, "title":Ljava/lang/String;
    const-string v2, "startTime"

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    const-wide/16 v3, 0x0

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v37

    move-wide/from16 v2, v37

    .line 219
    .local v2, "startMs":J
    iget-object v4, v1, Lcom/jichi/ob/api/KeepApi$getActivities$2;->this$0:Lcom/jichi/ob/api/KeepApi;

    invoke-static {v4, v2, v3}, Lcom/jichi/ob/api/KeepApi;->access$formatTime(Lcom/jichi/ob/api/KeepApi;J)Ljava/lang/String;

    move-result-object v31

    .line 220
    .local v31, "start":Ljava/lang/String;
    const-string v4, "distance"

    move-wide/from16 v37, v2

    .end local v2    # "startMs":J
    .local v37, "startMs":J
    const-wide/16 v2, 0x0

    invoke-virtual {v0, v4, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    const-wide v28, 0x408f400000000000L    # 1000.0

    div-double v32, v2, v28

    .line 221
    .local v32, "dist":D
    const-string v2, "duration"

    move-object/from16 v42, v13

    move/from16 v43, v14

    const-wide/16 v3, 0x0

    .end local v13    # "records":Lorg/json/JSONArray;
    .end local v14    # "i":I
    .local v42, "records":Lorg/json/JSONArray;
    .local v43, "i":I
    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v13

    long-to-int v2, v13

    .line 222
    .local v2, "dur":I
    new-instance v28, Lcom/jichi/ob/model/ActivityRecord;

    sget-object v35, Lcom/jichi/ob/model/DataSource;->KEEP:Lcom/jichi/ob/model/DataSource;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "|"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v36

    move/from16 v34, v2

    move-object/from16 v29, v10

    const/16 v39, 0x0

    .end local v2    # "dur":I
    .end local v10    # "id":Ljava/lang/String;
    .local v29, "id":Ljava/lang/String;
    .local v34, "dur":I
    invoke-direct/range {v28 .. v39}, Lcom/jichi/ob/model/ActivityRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DILcom/jichi/ob/model/DataSource;Ljava/lang/String;JLjava/lang/String;)V

    move-object/from16 v2, v28

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .end local v0    # "stats":Lorg/json/JSONObject;
    .end local v29    # "id":Ljava/lang/String;
    .end local v30    # "title":Ljava/lang/String;
    .end local v31    # "start":Ljava/lang/String;
    .end local v32    # "dist":D
    .end local v34    # "dur":I
    .end local v37    # "startMs":J
    goto :goto_378

    .line 207
    .end local v27    # "logs":Lorg/json/JSONArray;
    .end local v42    # "records":Lorg/json/JSONArray;
    .end local v43    # "i":I
    .local v10, "logs":Lorg/json/JSONArray;
    .restart local v13    # "records":Lorg/json/JSONArray;
    .restart local v14    # "i":I
    :cond_36c
    move-object/from16 v39, v2

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move-object/from16 v27, v10

    move-object/from16 v42, v13

    move/from16 v43, v14

    .line 206
    .end local v10    # "logs":Lorg/json/JSONArray;
    .end local v13    # "records":Lorg/json/JSONArray;
    .end local v14    # "i":I
    .restart local v27    # "logs":Lorg/json/JSONArray;
    .restart local v42    # "records":Lorg/json/JSONArray;
    .restart local v43    # "i":I
    :goto_378
    add-int/lit8 v11, v11, 0x1

    move/from16 v0, v19

    move-object/from16 v10, v27

    move-object/from16 v2, v39

    move-object/from16 v3, v40

    move-object/from16 v4, v41

    move-object/from16 v13, v42

    move/from16 v14, v43

    goto/16 :goto_252

    .end local v27    # "logs":Lorg/json/JSONArray;
    .end local v42    # "records":Lorg/json/JSONArray;
    .end local v43    # "i":I
    .restart local v10    # "logs":Lorg/json/JSONArray;
    .restart local v13    # "records":Lorg/json/JSONArray;
    .restart local v14    # "i":I
    :cond_38a
    move-object/from16 v39, v2

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move-object/from16 v27, v10

    move-object/from16 v42, v13

    move/from16 v43, v14

    .line 202
    .end local v10    # "logs":Lorg/json/JSONArray;
    .end local v11    # "j":I
    .end local v13    # "records":Lorg/json/JSONArray;
    .end local v14    # "i":I
    .end local v24    # "rec":Lorg/json/JSONObject;
    .restart local v42    # "records":Lorg/json/JSONArray;
    .restart local v43    # "i":I
    :goto_396
    add-int/lit8 v14, v43, 0x1

    move/from16 v10, v17

    move-object/from16 v11, v18

    move-object/from16 v0, v22

    move-object/from16 v2, v39

    move-object/from16 v3, v40

    move-object/from16 v4, v41

    move-object/from16 v13, v42

    .end local v43    # "i":I
    .restart local v14    # "i":I
    goto/16 :goto_212

    .end local v22    # "json":Lorg/json/JSONObject;
    .end local v42    # "records":Lorg/json/JSONArray;
    .local v0, "json":Lorg/json/JSONObject;
    .restart local v13    # "records":Lorg/json/JSONArray;
    :cond_3a8
    move-object/from16 v22, v0

    move-object/from16 v39, v2

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move-object/from16 v42, v13

    move/from16 v43, v14

    .line 225
    .end local v0    # "json":Lorg/json/JSONObject;
    .end local v13    # "records":Lorg/json/JSONArray;
    .end local v14    # "i":I
    .restart local v22    # "json":Lorg/json/JSONObject;
    .restart local v42    # "records":Lorg/json/JSONArray;
    add-int/lit8 v13, v21, 0x1

    .line 226
    .end local v21    # "pages":I
    .local v13, "pages":I
    const-string v0, "lastTimestamp"

    const-wide/16 v3, 0x0

    invoke-virtual {v9, v0, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v10

    .line 227
    .local v10, "next":J
    cmp-long v0, v10, v3

    if-lez v0, :cond_3d9

    cmp-long v0, v10, v25

    if-nez v0, :cond_3c7

    goto :goto_3d9

    .line 228
    :cond_3c7
    move-wide v14, v10

    .line 230
    .end local v25    # "lastDate":J
    .local v14, "lastDate":J
    const-wide/16 v2, 0x15e

    invoke-static {v2, v3}, Ljava/lang/Thread;->sleep(J)V

    move-object/from16 v11, v20

    move-object/from16 v2, v39

    move-object/from16 v3, v40

    move-object/from16 v4, v41

    const/4 v9, 0x1

    const/4 v10, 0x3

    .end local v9    # "data":Lorg/json/JSONObject;
    .end local v10    # "next":J
    .end local v16    # "attempt":I
    .end local v17    # "code":I
    .end local v18    # "body":Ljava/lang/String;
    .end local v22    # "json":Lorg/json/JSONObject;
    .end local v42    # "records":Lorg/json/JSONArray;
    goto/16 :goto_59

    .line 227
    .end local v14    # "lastDate":J
    .restart local v9    # "data":Lorg/json/JSONObject;
    .restart local v10    # "next":J
    .restart local v16    # "attempt":I
    .restart local v17    # "code":I
    .restart local v18    # "body":Ljava/lang/String;
    .restart local v22    # "json":Lorg/json/JSONObject;
    .restart local v25    # "lastDate":J
    .restart local v42    # "records":Lorg/json/JSONArray;
    :cond_3d9
    :goto_3d9
    move-object/from16 v11, v20

    move-object/from16 v2, v39

    move-object/from16 v3, v40

    move-object/from16 v4, v41

    const/4 v9, 0x1

    const/4 v10, 0x3

    goto/16 :goto_47

    .line 198
    .end local v17    # "code":I
    .end local v18    # "body":Ljava/lang/String;
    .end local v22    # "json":Lorg/json/JSONObject;
    .end local v42    # "records":Lorg/json/JSONArray;
    .restart local v0    # "json":Lorg/json/JSONObject;
    .local v10, "code":I
    .local v11, "body":Ljava/lang/String;
    .local v13, "records":Lorg/json/JSONArray;
    .restart local v21    # "pages":I
    :cond_3e5
    move-object/from16 v22, v0

    move-object/from16 v39, v2

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move/from16 v17, v10

    move-object/from16 v18, v11

    move-object/from16 v42, v13

    .line 199
    .end local v0    # "json":Lorg/json/JSONObject;
    .end local v10    # "code":I
    .end local v11    # "body":Ljava/lang/String;
    .end local v13    # "records":Lorg/json/JSONArray;
    .restart local v17    # "code":I
    .restart local v18    # "body":Ljava/lang/String;
    .restart local v22    # "json":Lorg/json/JSONObject;
    .restart local v42    # "records":Lorg/json/JSONArray;
    :goto_3f3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ": \u65e0 records"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v8, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 200
    move-object/from16 v11, v20

    move-object/from16 v2, v39

    move-object/from16 v3, v40

    move-object/from16 v4, v41

    const/4 v9, 0x1

    const/4 v10, 0x3

    goto/16 :goto_47

    .line 185
    .end local v9    # "data":Lorg/json/JSONObject;
    .end local v17    # "code":I
    .end local v18    # "body":Ljava/lang/String;
    .end local v22    # "json":Lorg/json/JSONObject;
    .end local v42    # "records":Lorg/json/JSONArray;
    .restart local v10    # "code":I
    .restart local v11    # "body":Ljava/lang/String;
    :cond_415
    move/from16 v17, v10

    move-object/from16 v18, v11

    .end local v10    # "code":I
    .end local v11    # "body":Ljava/lang/String;
    .restart local v17    # "code":I
    .restart local v18    # "body":Ljava/lang/String;
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Keep token \u8fc7\u671f(401)"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "$result":Ljava/lang/Object;
    throw v0
    :try_end_421
    .catch Ljava/lang/Exception; {:try_start_2a6 .. :try_end_421} :catch_511

    .line 170
    .end local v17    # "code":I
    .end local v25    # "lastDate":J
    .restart local v14    # "lastDate":J
    .local v18, "code":I
    .local v19, "body":Ljava/lang/String;
    .local v22, "req":Lokhttp3/Request;
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_421
    move-exception v0

    move-wide/from16 v25, v14

    move-object v2, v0

    .end local v14    # "lastDate":J
    .restart local v25    # "lastDate":J
    goto :goto_42c

    .end local v22    # "req":Lokhttp3/Request;
    .end local v25    # "lastDate":J
    .local v9, "req":Lokhttp3/Request;
    .restart local v14    # "lastDate":J
    :catchall_426
    move-exception v0

    move-object/from16 v22, v9

    move-wide/from16 v25, v14

    move-object v2, v0

    .end local v7    # "out":Ljava/util/List;
    .end local v8    # "failures":Ljava/util/List;
    .end local v9    # "req":Lokhttp3/Request;
    .end local v12    # "type":Ljava/lang/String;
    .end local v14    # "lastDate":J
    .end local v16    # "attempt":I
    .end local v18    # "code":I
    .end local v19    # "body":Ljava/lang/String;
    .end local v21    # "pages":I
    .end local p1    # "$result":Ljava/lang/Object;
    :goto_42c
    :try_start_42c
    throw v2
    :try_end_42d
    .catchall {:try_start_42c .. :try_end_42d} :catchall_42d

    .restart local v7    # "out":Ljava/util/List;
    .restart local v8    # "failures":Ljava/util/List;
    .restart local v12    # "type":Ljava/lang/String;
    .restart local v16    # "attempt":I
    .restart local v18    # "code":I
    .restart local v19    # "body":Ljava/lang/String;
    .restart local v21    # "pages":I
    .restart local v22    # "req":Lokhttp3/Request;
    .restart local v25    # "lastDate":J
    .restart local p1    # "$result":Ljava/lang/Object;
    :catchall_42d
    move-exception v0

    :try_start_42e
    invoke-static {v10, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "$result":Ljava/lang/Object;
    throw v0

    .line 158
    .end local v16    # "attempt":I
    .end local v18    # "code":I
    .end local v19    # "body":Ljava/lang/String;
    .end local v21    # "pages":I
    .end local v22    # "req":Lokhttp3/Request;
    .end local v25    # "lastDate":J
    .local v13, "pages":I
    .restart local v14    # "lastDate":J
    .restart local p1    # "$result":Ljava/lang/Object;
    :cond_432
    move-object/from16 v39, v2

    move-object/from16 v40, v3

    move-object/from16 v41, v4

    move-object/from16 v20, v11

    move/from16 v21, v13

    move-wide/from16 v25, v14

    .end local v13    # "pages":I
    .end local v14    # "lastDate":J
    .restart local v21    # "pages":I
    .restart local v25    # "lastDate":J
    const/4 v9, 0x1

    const/4 v10, 0x3

    goto/16 :goto_47

    .line 233
    .end local v12    # "type":Ljava/lang/String;
    .end local v21    # "pages":I
    .end local v25    # "lastDate":J
    :cond_442
    move-object v0, v8

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4b7

    .line 234
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v0
    :try_end_44f
    .catch Ljava/lang/Exception; {:try_start_42e .. :try_end_44f} :catch_511

    const-string v2, "; "

    if-nez v0, :cond_48b

    .line 235
    :try_start_453
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v0

    move-object v9, v8

    check-cast v9, Ljava/lang/Iterable;

    move-object v10, v2

    check-cast v10, Ljava/lang/CharSequence;

    const/16 v16, 0x3e

    const/16 v17, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v9 .. v17}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Keep \u90e8\u5206\u7c7b\u578b\u62c9\u53d6\u5931\u8d25(\u5df2\u62c9\u5230"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "\u6761): "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4b7

    .line 234
    :cond_48b
    new-instance v0, Ljava/lang/IllegalStateException;

    move-object v9, v8

    check-cast v9, Ljava/lang/Iterable;

    move-object v10, v2

    check-cast v10, Ljava/lang/CharSequence;

    const/16 v16, 0x3e

    const/16 v17, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    invoke-static/range {v9 .. v17}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Keep \u62c9\u53d6\u5931\u8d25: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p1    # "$result":Ljava/lang/Object;
    throw v0

    .line 238
    .restart local p1    # "$result":Ljava/lang/Object;
    :cond_4b7
    :goto_4b7
    move-object v0, v7

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$distinctBy$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 787
    .local v2, "$i$f$distinctBy":I
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 788
    .local v3, "set$iv":Ljava/util/HashSet;
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 789
    .local v4, "list$iv":Ljava/util/ArrayList;
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4c9
    :goto_4c9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_4e6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    .line 790
    .local v9, "e$iv":Ljava/lang/Object;
    move-object v10, v9

    check-cast v10, Lcom/jichi/ob/model/ActivityRecord;

    .local v10, "it":Lcom/jichi/ob/model/ActivityRecord;
    const/4 v11, 0x0

    .line 238
    .local v11, "$i$a$-distinctBy-KeepApi$getActivities$2$1":I
    invoke-virtual {v10}, Lcom/jichi/ob/model/ActivityRecord;->getId()Ljava/lang/String;

    move-result-object v12

    .line 790
    .end local v10    # "it":Lcom/jichi/ob/model/ActivityRecord;
    .end local v11    # "$i$a$-distinctBy-KeepApi$getActivities$2$1":I
    nop

    .line 791
    .local v12, "key$iv":Ljava/lang/Object;
    invoke-virtual {v3, v12}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4c9

    .line 792
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4c9

    .line 794
    .end local v9    # "e$iv":Ljava/lang/Object;
    .end local v12    # "key$iv":Ljava/lang/Object;
    :cond_4e6
    move-object v5, v4

    check-cast v5, Ljava/util/List;

    .end local v0    # "$this$distinctBy$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$distinctBy":I
    .end local v3    # "set$iv":Ljava/util/HashSet;
    .end local v4    # "list$iv":Ljava/util/ArrayList;
    check-cast v5, Ljava/lang/Iterable;

    .line 239
    nop

    .local v5, "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    const/4 v0, 0x0

    .line 795
    .local v0, "$i$f$sortedByDescending":I
    new-instance v2, Lcom/jichi/ob/api/KeepApi$getActivities$2$invokeSuspend$$inlined$sortedByDescending$1;

    invoke-direct {v2}, Lcom/jichi/ob/api/KeepApi$getActivities$2$invokeSuspend$$inlined$sortedByDescending$1;-><init>()V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v5, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v2

    .end local v0    # "$i$f$sortedByDescending":I
    .end local v5    # "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    check-cast v2, Ljava/lang/Iterable;

    .line 240
    iget v0, v1, Lcom/jichi/ob/api/KeepApi$getActivities$2;->$skip:I

    iget v3, v1, Lcom/jichi/ob/api/KeepApi$getActivities$2;->$limit:I

    add-int/2addr v0, v3

    const/4 v3, 0x1

    invoke-static {v0, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    invoke-static {v2, v0}, Lkotlin/collections/CollectionsKt;->take(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 241
    iget v2, v1, Lcom/jichi/ob/api/KeepApi$getActivities$2;->$skip:I

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->drop(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0
    :try_end_510
    .catch Ljava/lang/Exception; {:try_start_453 .. :try_end_510} :catch_511

    .line 245
    .end local v7    # "out":Ljava/util/List;
    .end local v8    # "failures":Ljava/util/List;
    return-object v0

    .line 242
    :catch_511
    move-exception v0

    .line 243
    .local v0, "e":Ljava/lang/Exception;
    const-string v2, "Keep getActivities error"

    move-object v3, v0

    check-cast v3, Ljava/lang/Throwable;

    invoke-static {v6, v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 244
    goto :goto_51c

    :goto_51b
    throw v0

    :goto_51c
    goto :goto_51b

    nop

    :pswitch_data_51e
    .packed-switch 0x0
        :pswitch_1c
    .end packed-switch

    :sswitch_data_524
    .sparse-switch
        0x1ad -> :sswitch_125
        0x1f7 -> :sswitch_125
    .end sparse-switch

    :sswitch_data_52e
    .sparse-switch
        -0x488e1fe8 -> :sswitch_2f1
        -0x5734d23 -> :sswitch_2e1
        0x6527f10 -> :sswitch_2d3
        0x49291423 -> :sswitch_2c3
        0x4c1008da -> :sswitch_2b5
        0x5c6f15bf -> :sswitch_2a6
    .end sparse-switch
.end method
