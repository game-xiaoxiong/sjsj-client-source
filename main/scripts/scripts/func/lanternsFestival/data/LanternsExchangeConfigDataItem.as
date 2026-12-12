package func.lanternsFestival.data
{
   import data.GameData;
   import data.propData.PropBaseData;
   import ui.commonComponent.CommonExchangeItemData;
   import utils.StringUtil;
   
   public class LanternsExchangeConfigDataItem extends CommonExchangeItemData
   {
      
      public function LanternsExchangeConfigDataItem(param1:Object)
      {
         super();
         abs_creatFromCfg(param1);
      }
      
      override protected function abs_creatFromCfg(param1:Object) : void
      {
         var _loc5_:Array = null;
         var _loc3_:PropBaseData = null;
         super.abs_creatFromCfg(param1);
         this.id = int(param1["ExchangeId"]);
         this.resNum = int(param1["ResNum"]);
         var _loc2_:Array = StringUtil.extractStringToArray(param1["RewardList"],";");
         for each(var _loc4_:String in _loc2_)
         {
            _loc5_ = StringUtil.extractStringToIntArray(_loc4_);
            _loc3_ = GameData.g_propList.getProp(_loc5_[0]);
            if(_loc3_)
            {
               _loc3_.curHeapNum = _loc5_[1];
               this.propVec.push(_loc3_);
            }
         }
         this.exchMax = int(param1["LimitCnt"]);
         this.resType = 30138;
         this.dataFrom = "propLanternsExchange";
      }
   }
}

