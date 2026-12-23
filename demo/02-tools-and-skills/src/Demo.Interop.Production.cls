/// 受注ファイルを受け取って、別のフォルダに渡すだけの小さなプロダクション
Class Demo.Interop.Production Extends Ens.Production
{

XData ProductionDefinition
{
<Production Name="Demo.Interop.Production" LogGeneralTraceEvents="false">
  <Description>受注ファイルの受け渡し</Description>
  <ActorPoolSize>1</ActorPoolSize>
  <Item Name="OrderFileIn" ClassName="EnsLib.File.PassthroughService" PoolSize="1" Enabled="true">
    <Setting Target="Adapter" Name="FilePath">/tmp/order/in/</Setting>
    <Setting Target="Adapter" Name="FileSpec">*.csv</Setting>
    <Setting Target="Host" Name="TargetConfigNames">OrderFileOut</Setting>
  </Item>
  <Item Name="OrderFileOut" ClassName="EnsLib.File.PassthroughOperation" PoolSize="1" Enabled="true">
    <Setting Target="Adapter" Name="FilePath">/tmp/order/out/</Setting>
  </Item>
</Production>
}

}
