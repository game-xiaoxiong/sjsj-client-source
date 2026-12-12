package func.expedTreeman.exchange
{
   import data.GameData;
   import data.propData.PropBaseData;
   import ui.commonComponent.CommonExchangeItemData;
   import utils.StringUtil;
   
   public class ExpedTreemanExchangeData extends CommonExchangeItemData
   {
      
      public function ExpedTreemanExchangeData(param1:Object)
      {
         super();
         abs_creatFromCfg(param1);
      }
      
      override protected function abs_creatFromCfg(param1:Object) : void
      {
         var _loc3_:PropBaseData = null;
         this.id = int(param1["ExchID"]);
         this.resNum = int(param1["Cnt2del"]);
         var _loc2_:Array = StringUtil.extractStringToArrayInArray(param1["RewardList"]);
         for each(var _loc4_:Array in _loc2_)
         {
            _loc3_ = GameData.g_propList.getProp(_loc4_[0]);
            if(_loc3_)
            {
               _loc3_.curHeapNum = _loc4_[1];
               if(_loc4_.length >= 2 && _loc4_[2] == 1)
               {
                  _loc3_.quality = 4;
               }
               this.propVec.push(_loc3_);
            }
         }
         this.exchMax = int(param1["ExchMax"]);
         this.isOnce = int(param1["ExchMax"]) <= 1;
         this.resType = 30131;
         this.dataFrom = "propExpedTreeExch";
      }
   }
}

