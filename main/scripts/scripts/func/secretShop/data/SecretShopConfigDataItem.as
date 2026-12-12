package func.secretShop.data
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import ui.commonComponent.CommonExchangeItemData;
   import ui.prompt.PromptControl;
   import utils.StringUtil;
   
   public class SecretShopConfigDataItem extends CommonExchangeItemData
   {
      
      private var m_exchangeType:int;
      
      private var m_isTreasure:Boolean;
      
      private var m_needConfirm:Boolean;
      
      private var m_staticCount:int;
      
      private var m_propItemId:int;
      
      public function SecretShopConfigDataItem(param1:Object)
      {
         var _loc4_:int = 0;
         var _loc2_:MallData = null;
         var _loc3_:int = 0;
         super();
         m_id = int(param1["Id"]);
         var _loc5_:Array = StringUtil.extractStringToIntArray(param1["Params"]);
         m_staticCount = int(param1["StaticNum"]);
         m_startTime = int(param1["StartTime"]);
         m_endTime = Number(param1["EndTime"]);
         m_exchangeType = _loc5_[0];
         switch(_loc5_[0])
         {
            case 1:
               _loc4_ = int(_loc5_[1]);
               _loc2_ = MallDataControl.getInstance().getMallDataByIndex(_loc4_);
               if(_loc2_ == null)
               {
                  PromptControl.getInstance().debugText("商城物品" + _loc4_ + "不存在",1);
                  return;
               }
               m_propItemId = _loc2_.prop.itemId;
               m_prop = GameData.g_propList.getProp(m_propItemId);
               m_resNum = _loc2_.price * m_staticCount;
               m_resType = _loc2_.sellState;
               if(_loc2_.sellState == 10)
               {
                  m_resType = 83;
               }
               break;
            case 2:
               _loc3_ = int(_loc5_[1]);
               m_prop = GameData.g_propList.getProp(_loc3_);
               m_resNum = _loc5_[2];
               m_resType = _loc5_[3];
         }
         trace(m_id);
         if(m_id == 25)
         {
            trace(m_prop);
         }
         if(m_prop)
         {
            m_prop.curHeapNum = m_staticCount;
         }
         else
         {
            trace("null");
         }
         m_isTreasure = int(param1["IsTreasure"]) == 1;
         m_needConfirm = int(param1["NeedConfirm"]) == 1;
      }
      
      public function get exchangeType() : int
      {
         return m_exchangeType;
      }
      
      public function get needConfirm() : Boolean
      {
         return m_needConfirm;
      }
      
      public function get isTreasure() : Boolean
      {
         return m_isTreasure;
      }
   }
}

