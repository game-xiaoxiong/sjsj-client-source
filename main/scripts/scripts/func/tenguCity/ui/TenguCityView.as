package func.tenguCity.ui
{
   import cfg.Global;
   import control.TimeManage;
   import flash.display.MovieClip;
   import func.delayMsg.DelayMsgControl;
   import func.kingdom.KingdomModule;
   import func.mission.MissionModule;
   import func.tenguCity.TenguCityModule;
   import func.tenguCity.TenguCityStoryControl;
   import func.tenguCity.data.TenguCityConfigData;
   import func.tenguCity.data.TenguCityData;
   import uiComponent.window.F_window;
   
   public class TenguCityView extends F_window
   {
      
      public static const BUILDING_COUNT:int = 8;
      
      public static const CITYPROGRESS_ATTACKING:int = 1;
      
      public static const CITYPROGRESS_RECOVER:int = 2;
      
      public static const CITYPROGRESS_END:int = 3;
      
      private var m_data:TenguCityData;
      
      private var m_buildingUIVec:Vector.<TenguBuildingUI>;
      
      private var m_announcementUI:TenguAnnouncementUI;
      
      private var m_cityStatus:int;
      
      private var m_progressId:int = -1;
      
      private var m_storyControl:TenguCityStoryControl;
      
      private var m_isOpenTime:Boolean = false;
      
      private var m_moonUI:TenguMoonUI;
      
      public function TenguCityView()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = false;
         m_barType = 1;
         isExclusive = true;
         exclusiveType = 1;
         m_resourceList = ["TenguCity"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
         updateWhenShow();
      }
      
      private function updateWhenShow() : void
      {
         TenguCityModule.getInstance().requestMoonWarData();
         m_progressId = -1;
         updateBuildingVec();
         checkAndPlayStory();
         MissionModule.getInstance().taskListVisible = false;
         TimeManage.getInstance().add(1000,updateWhenTick);
      }
      
      private function updateWhenTick() : void
      {
         updateBuildingVec();
         updateMoonProgress();
         updateSunquanMessage();
         DelayMsgControl.getInstance().pushOutSceneDelayCallBack(checkAndPlayStory);
      }
      
      private function updateSunquanMessage() : void
      {
         var _loc1_:String = null;
         if(m_data.isOpenTime)
         {
            _loc1_ = TenguCityConfigData.getInstance().getProgressDicById(m_data.progressId).sunquanDesc;
            m_announcementUI.message = _loc1_;
         }
         else
         {
            _loc1_ = m_data.nextTime;
            m_announcementUI.message = "勇敢的小武将，我们将会在 \n【" + _loc1_ + "】\n发动进攻，请准时参战";
         }
      }
      
      private function updateMoonProgress() : void
      {
         var _loc1_:int = m_data.progressValue - 40;
         if(_loc1_ < 0)
         {
            m_moonUI.moonProgress = 0;
            return;
         }
         m_moonUI.moonProgress = (m_data.progressValue - 40) / 200 * 100;
      }
      
      public function updateWhenProtocal() : void
      {
         if(!m_loadCompleted)
         {
            return;
         }
         m_announcementUI.updateWhenProtocal();
      }
      
      private function checkAndPlayStory() : void
      {
         m_storyControl.checkAndPlayStory();
      }
      
      override public function hide() : void
      {
         super.hide();
         if(!m_loadCompleted)
         {
            return;
         }
         MissionModule.getInstance().taskListVisible = true;
         TimeManage.getInstance().remove(updateWhenTick);
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("TenguCity_MainView_Mc") as MovieClip;
         this.initName();
         m_data = TenguCityModule.getInstance().tenguCityData;
         super.createChildren();
         updateWhenShow();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_buildingUIVec = new Vector.<TenguBuildingUI>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_buildingUIVec.push(new TenguBuildingUI(m_mainView["fla_mcBuilding" + (_loc1_ + 1)],_loc1_ + 1));
            pushMovingObject(m_buildingUIVec[_loc1_].content);
            m_buildingUIVec[_loc1_].status = 1;
            _loc1_++;
         }
         m_announcementUI = new TenguAnnouncementUI(m_mainView["fla_mcAnnouncement"]);
         m_storyControl = new TenguCityStoryControl();
         m_moonUI = new TenguMoonUI(m_mainView["fla_mcMoon"]);
         pushMovingObject(m_moonUI.content);
      }
      
      private function updateBuildingVec() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(m_progressId != m_data.progressId || m_isOpenTime != m_data.isOpenTime)
         {
            m_progressId = m_data.progressId;
            m_isOpenTime = m_data.isOpenTime;
            _loc2_ = 0;
            while(_loc2_ < 8)
            {
               _loc1_ = _loc2_ + 1;
               if(_loc1_ < m_data.buildingId)
               {
                  m_buildingUIVec[_loc2_].status = 3;
               }
               else if(_loc1_ > m_data.buildingId)
               {
                  m_buildingUIVec[_loc2_].status = 1;
               }
               else if(m_isOpenTime)
               {
                  m_buildingUIVec[_loc2_].status = 2;
               }
               else
               {
                  m_buildingUIVec[_loc2_].status = 3;
               }
               if(m_data.isOpenTime == false && _loc1_ == m_data.nextBuildingId)
               {
                  m_buildingUIVec[_loc2_].status = 4;
               }
               _loc2_++;
            }
            if(m_progressId == 12 || m_data.timeStatus == 3)
            {
               recoverTenguCity();
               return;
            }
            trace("progressValue, " + m_data.progressValue);
            trace("progressId, " + m_data.progressId);
            trace("buildingId, " + m_data.buildingId);
            trace("isOpenTime, " + m_data.isOpenTime);
            trace("nextBuildingId, " + m_data.nextBuildingId);
            trace("nextTime, " + m_data.nextTime);
            return;
         }
      }
      
      private function recoverTenguCity() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < 8 - 1)
         {
            m_buildingUIVec[_loc1_].status = 1;
            _loc1_++;
         }
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         KingdomModule.getInstance().openPanel();
      }
   }
}

