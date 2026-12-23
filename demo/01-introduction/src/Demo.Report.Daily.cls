/// 日次売上レポート
Class Demo.Report.Daily
{

/// ^Order の金額を合計する
ClassMethod Total() As %Numeric
{
    Set total = 0, id = ""
    For {
        Set id = $Order(^Order(id))
        Quit:id=""
        Set total = total + $ListGet(^Order(id), 2
    }
    Quit total
}

}
