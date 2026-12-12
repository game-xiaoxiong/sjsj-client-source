package func.soulLevelReward
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import utils.CommonUtils;
   
   public class SoulLevelLotteryControl
   {
      
      private static var m_instance:SoulLevelLotteryControl;
      
      private var m_blsUpgradeArr:Array;
      
      public function SoulLevelLotteryControl()
      {
         super();
         if(m_instance)
         {
            throw Error("单例！");
         }
         this.initLotteryData();
      }
      
      public static function getInstance() : SoulLevelLotteryControl
      {
         if(!m_instance)
         {
            m_instance = new SoulLevelLotteryControl();
         }
         return m_instance;
      }
      
      private function initLotteryData() : void
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Array = null;
         m_blsUpgradeArr = [];
         var _loc3_:Object = Global.g_ResourcesManager.getResXMLObject("propBLSUP");
         for each(var _loc1_:Object in _loc3_)
         {
            if(!(_loc1_ is String))
            {
               _loc2_ = int(_loc1_["Type"]);
               _loc4_ = int(_loc1_["RewardId"]);
               _loc5_ = CommonUtils.readRewardArrFromXML(_loc1_["RewardList"]);
               m_blsUpgradeArr[_loc4_] = _loc5_[0];
            }
         }
      }
      
      public function getRewardById(param1:int) : PropBaseData
      {
         return m_blsUpgradeArr[param1];
      }
   }
}

