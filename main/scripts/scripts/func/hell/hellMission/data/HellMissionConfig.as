package func.hell.hellMission.data
{
   import cfg.Global;
   
   public class HellMissionConfig
   {
      
      private static var g_instance:HellMissionConfig;
      
      private var m_missionList:Array;
      
      public function HellMissionConfig()
      {
         super();
      }
      
      public static function getInstanc() : HellMissionConfig
      {
         if(!g_instance)
         {
            g_instance = new HellMissionConfig();
         }
         return g_instance;
      }
      
      private function initMissionConfig() : void
      {
         var _loc3_:HellMissionData = null;
         m_missionList = [];
         var _loc1_:Object = Global.g_ResourcesManager.getResXMLObject("propHellMapCond");
         for each(var _loc2_:Object in _loc1_)
         {
            if(!(_loc2_ is String))
            {
               _loc3_ = new HellMissionData();
               _loc3_.condId = _loc2_.CondId;
               _loc3_.camp = _loc2_.Camp;
               _loc3_.setQuality(_loc2_.Group);
               _loc3_.reputation = _loc2_.Reputation;
               _loc3_.rewardId = _loc2_.RewardId;
               m_missionList[_loc3_.condId] = _loc3_;
            }
         }
      }
      
      public function getMission(param1:int) : HellMissionData
      {
         if(!m_missionList)
         {
            initMissionConfig();
         }
         var _loc2_:HellMissionData = m_missionList[param1];
         if(_loc2_)
         {
            return _loc2_.clone();
         }
         return null;
      }
   }
}

