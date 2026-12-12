package func.springGPReward
{
   import data.GameData;
   import data.PackRewardConfigData;
   import data.propData.PropBaseData;
   
   public class ConfigItem
   {
      
      private var m_id:int;
      
      private var m_boyRewardProp:Vector.<PropBaseData>;
      
      private var m_girlRewardProp:Vector.<PropBaseData>;
      
      private var m_gold:int;
      
      private var m_page:int;
      
      private var m_gpMonth:int;
      
      private var m_gameText:String = "";
      
      public function ConfigItem(param1:Object)
      {
         super();
         m_id = param1.RewardId;
         var _loc2_:int = int(param1.BoyRewardId);
         var _loc3_:int = int(param1.GirlRewardId);
         m_boyRewardProp = PackRewardConfigData.getInstance().getItem(_loc2_).rawList;
         m_girlRewardProp = PackRewardConfigData.getInstance().getItem(_loc3_).rawList;
         m_gold = int(param1.GoldConsume);
         m_gpMonth = int(param1.BuyGPMounth);
         m_page = int(param1.Page);
         m_gameText = param1.GameText;
      }
      
      public function get gameText() : String
      {
         return m_gameText;
      }
      
      public function get girlRewardProp() : Vector.<PropBaseData>
      {
         return m_girlRewardProp;
      }
      
      public function get boyRewardProp() : Vector.<PropBaseData>
      {
         return m_boyRewardProp;
      }
      
      public function get gpMonth() : int
      {
         return m_gpMonth;
      }
      
      public function get gold() : int
      {
         return m_gold;
      }
      
      public function get page() : int
      {
         return m_page;
      }
      
      public function getRewardByIndex(param1:int) : PropBaseData
      {
         var _loc2_:Vector.<PropBaseData> = undefined;
         switch(int(GameData.me.sex))
         {
            case 0:
               _loc2_ = m_girlRewardProp;
               break;
            default:
               _loc2_ = m_boyRewardProp;
         }
         if(_loc2_ && param1 <= _loc2_.length)
         {
            return _loc2_[param1 - 1];
         }
         return null;
      }
      
      public function get id() : int
      {
         return m_id;
      }
   }
}

