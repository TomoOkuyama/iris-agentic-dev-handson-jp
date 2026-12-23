/// 優良顧客（ポイントとランクを持つ）
Class Demo.PremiumCustomer Extends Demo.Customer
{

Property Points As %Integer [ InitialExpression = 0 ];

Property Rank As %String(VALUELIST = ",Gold,Silver,Bronze");

}
