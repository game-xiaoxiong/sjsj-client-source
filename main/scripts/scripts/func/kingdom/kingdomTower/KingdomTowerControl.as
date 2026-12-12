package func.kingdom.kingdomTower
{
   import cfg.staticCFG;
   import control.TimeManage;
   import cookie.CacheData;
   import data.GameData;
   import func.kingdom.KingdomModule;
   import func.kingdom.childFunc.KingdomWorldAttack;
   import func.kingdom.data.HomeBuildingData;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.data.TowerBuildingData;
   import func.kingdom.protocal.KingdomTowerSend;
   import utils.DateManage;
   import utils.RandomBySeed;
   
   public class KingdomTowerControl
   {
      
      private static var g_instance:KingdomTowerControl;
      
      private var m_reportPanel:KingdomTowerReprotPanel;
      
      private var m_towerData:TowerBuildingData;
      
      private var m_endTime:int = -1;
      
      private var m_isSent:Boolean = false;
      
      public function KingdomTowerControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         m_reportPanel = new KingdomTowerReprotPanel();
         m_towerData = KingdomDataControl.getInstance().getBuildingData(7) as TowerBuildingData;
      }
      
      public static function getInstance() : KingdomTowerControl
      {
         if(g_instance)
         {
            return g_instance;
         }
         g_instance = new KingdomTowerControl();
         return g_instance;
      }
      
      public function getMyEndTime() : int
      {
         var _loc4_:KingdomTowerConfigDataItem = KingdomTowerConfigData.getInstance().getTodayEvent();
         var _loc1_:int = GameData.me.id + _loc4_.startTimeStamp;
         var _loc3_:RandomBySeed = new RandomBySeed(_loc1_);
         var _loc5_:int = _loc4_.endTimeStamp - _loc4_.startTimeStamp;
         if(m_endTime < 0)
         {
            m_endTime = _loc3_.getRandomInRange(0,_loc5_);
         }
         return int(_loc4_.startTimeStamp + m_endTime);
      }
      
      public function checkIsInWorldTime() : int
      {
         var _loc3_:HomeBuildingData = KingdomDataControl.getInstance().getBuildingData(1) as HomeBuildingData;
         if(_loc3_.level < 10)
         {
            return -2;
         }
         var _loc2_:KingdomTowerConfigDataItem = KingdomTowerConfigData.getInstance().getTodayEvent();
         var _loc1_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc2_ == null)
         {
            return -1;
         }
         if(_loc1_ >= _loc2_.startTimeStamp - 300 && _loc1_ < getMyEndTime())
         {
            return 0;
         }
         if(_loc1_ == getMyEndTime())
         {
            return 1;
         }
         if(_loc1_ > getMyEndTime())
         {
            return 2;
         }
         return 3;
      }
      
      public function startCheckTime() : void
      {
         checkTime();
         TimeManage.getInstance().add(1000,checkTime);
      }
      
      private function checkTime() : void
      {
         var _loc2_:KingdomTowerConfigDataItem = null;
         var _loc3_:int = 0;
         var _loc1_:KingdomWorldAttack = KingdomModule.getInstance().getChildFuncById(3) as KingdomWorldAttack;
         if(checkIsInWorldTime() == 0)
         {
            _loc2_ = KingdomTowerConfigData.getInstance().getTodayEvent();
            if(_loc2_.id == m_towerData.reportId)
            {
               return;
            }
            if(_loc1_)
            {
               _loc1_.playAnimation();
               _loc3_ = DateManage.getInstance().getTime().time / 1000;
               _loc1_.updateTime(getMyEndTime() - _loc3_);
            }
         }
         else if(checkIsInWorldTime() == 1)
         {
            m_isSent = true;
            KingdomTowerSend.request_unify_tower_get_reward(KingdomTowerConfigData.getInstance().getTodayEvent().id);
         }
         else if(checkIsInWorldTime() == 2)
         {
            if(m_isSent == false)
            {
               KingdomTowerSend.request_unify_tower_get_reward(KingdomTowerConfigData.getInstance().getTodayEvent().id);
               m_isSent = true;
            }
            if(_loc1_)
            {
               _loc1_.stopAnimation();
            }
            if(staticCFG.debugMode == 0)
            {
               TimeManage.getInstance().remove(checkTime);
            }
         }
         else if(_loc1_)
         {
            _loc1_.stopAnimation();
         }
      }
      
      public function openTowerReportPanel() : void
      {
         saveReportCache();
         m_reportPanel.show();
      }
      
      public function saveReportCache() : void
      {
         var _loc2_:TowerBuildingData = KingdomDataControl.getInstance().getBuildingData(7) as TowerBuildingData;
         var _loc1_:KingdomTowerConfigDataItem = KingdomTowerConfigData.getInstance().getTodayEvent();
         CacheData.getInstance().kingdomTowerEventId = _loc2_.reportId * 10 + (_loc1_.id - _loc2_.reportId > 1 ? 1 : 0);
         KingdomModule.getInstance().update(7);
      }
      
      public function checkReportCache() : Boolean
      {
         var _loc2_:TowerBuildingData = KingdomDataControl.getInstance().getBuildingData(7) as TowerBuildingData;
         var _loc1_:KingdomTowerConfigDataItem = KingdomTowerConfigData.getInstance().getTodayEvent();
         if(CacheData.getInstance().kingdomTowerEventId == _loc2_.reportId * 10 + (_loc1_.id - _loc2_.reportId > 1 ? 1 : 0))
         {
            return true;
         }
         return false;
      }
      
      public function checkShowReport() : Boolean
      {
         var _loc2_:TowerBuildingData = KingdomDataControl.getInstance().getBuildingData(7) as TowerBuildingData;
         var _loc1_:KingdomTowerConfigDataItem = KingdomTowerConfigData.getInstance().getTodayEvent();
         if(_loc1_ && KingdomTowerControl.getInstance().checkReportCache() == false && (_loc2_.reportId != 0 || _loc1_.id - _loc2_.reportId > 1))
         {
            return true;
         }
         return false;
      }
   }
}

