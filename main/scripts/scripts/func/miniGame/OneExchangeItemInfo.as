package func.miniGame
{
   import data.GameData;
   import data.propData.PropBaseData;
   
   public class OneExchangeItemInfo
   {
      
      public var m_rewardName:String;
      
      public var m_rewardCost:int;
      
      public var m_limit:int;
      
      public var m_exchangeTimes:int;
      
      public var m_prop:PropBaseData;
      
      public var m_itemNum:int;
      
      public function OneExchangeItemInfo(param1:int)
      {
         super();
         var _loc3_:OneExchangeAttribute = MiniGameExchangeXMLData.getInstance().getExchangeAttributeDataById(param1 + 1);
         var _loc2_:int = _loc3_.itemId;
         m_prop = GameData.g_propList.getProp(_loc2_);
         m_rewardName = m_prop.name;
         if(MiniGameModule.getInstance().exchangeDic[_loc2_])
         {
            m_exchangeTimes = MiniGameModule.getInstance().exchangeDic[_loc2_];
         }
         else
         {
            m_exchangeTimes = 0;
         }
         MiniGameModule.getInstance().itemIdArr[param1] = _loc2_;
         m_itemNum = _loc3_.itemNum;
         m_rewardCost = _loc3_.price;
         m_limit = _loc3_.limit;
      }
   }
}

