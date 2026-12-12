.class public final Lcom/jichi/ob/api/OutbaseTerminal;
.super Ljava/lang/Object;

# r54 Outbase 分类辅助 = 9.7.1(r36) 口径
# “待处理/成功”contains 分类；不含 r50 终态轮询/预检/任何网络请求
# 签名保持 r51 尾部调用形态：finalizeResult(sessionId, rawMsg, rawSkip, record)

.method public static finalizeResult(Ljava/lang/String;Ljava/lang/String;ZLcom/jichi/ob/model/ActivityRecord;)Lcom/jichi/ob/api/UploadEngine$UploadResult;
    .locals 8

    # msg 空安全
    if-eqz p1, :cond_ot_empty

    move-object v3, p1

    goto :cond_ot_msg

    :cond_ot_empty
    const-string v3, ""

    :cond_ot_msg
    # pending = msg.contains("待处理")
    const-string v0, "待处理"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    # success = !rawSkip && msg.contains("成功") && !pending
    const/4 v1, 0x0

    if-nez p2, :cond_ot_done

    const-string v0, "成功"

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_ot_done

    if-nez v5, :cond_ot_done

    const/4 v1, 0x1

    :cond_ot_done
    # UploadResult(success=v1, targetId=null(v2), msg=v3, skipped=p2(v4), pending=v5, mask=2, marker=null)
    const/4 v2, 0x0

    move v4, p2

    const/4 v6, 0x2

    const/4 v7, 0x0

    new-instance v0, Lcom/jichi/ob/api/UploadEngine$UploadResult;

    invoke-direct/range {v0 .. v7}, Lcom/jichi/ob/api/UploadEngine$UploadResult;-><init>(ZLjava/lang/String;Ljava/lang/String;ZZILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-object v0
.end method
