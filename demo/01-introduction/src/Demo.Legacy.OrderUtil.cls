/// 昔から使われている受注ユーティリティ（^Order を直接読み書きする）
Class Demo.Legacy.OrderUtil
{

/// 受注を ^Order に登録する
ClassMethod Add(id As %Integer, customer As %String, amount As %Numeric) As %Status
{
    Set ^Order(id) = $ListBuild(customer, amount, +$Horolog)
    Quit $$$OK
}

/// 受注金額を返す
ClassMethod GetAmount(id As %Integer) As %Numeric
{
    Quit $ListGet($Get(^Order(id)), 2)
}

}
