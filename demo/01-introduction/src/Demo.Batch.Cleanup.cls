/// 夜間バッチ：古い受注を削除する
Class Demo.Batch.Cleanup
{

ClassMethod Run(days As %Integer = 365)
{
    Set limit = +$Horolog - days
    Set id = ""
    For {
        Set id = $Order(^Order(id))
        Quit:id=""
        If $ListGet(^Order(id), 3) < limit Kill ^Order(id)
    }
}

}
