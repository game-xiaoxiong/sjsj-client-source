package func.tenguCity.ui
{
   import cfg.Global;
   import flash.display.MovieClip;
   import func.tenguCity.TenguCityModule;
   import func.tenguCity.data.TenguAchievementData;
   import uiComponent.window.F_window;
   
   public class TenguAwardPanel extends F_window
   {
      
      private var m_awardItemUIVec:Vector.<TenguAwardItemUI>;
      
      private var m_rewardItemUI:TenguAwardItemUI;
      
      public function TenguAwardPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = true;
         m_barType = 2;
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
      
      private function requestFreshData() : void
      {
         TenguCityModule.getInstance().requestMoonWarData();
      }
      
      private function updateWhenShow() : void
      {
         m_mainView.x = stage.width / 2 - m_mainView.width / 2;
         m_mainView.y = stage.height / 2 - m_mainView.height / 2;
         requestFreshData();
         updateWhenProtocal();
      }
      
      public function updateWhenProtocal() : void
      {
         if(!this.m_loadCompleted || !this.isPopUp)
         {
            return;
         }
         var _loc1_:TenguAchievementData = TenguCityModule.getInstance().tenguAchieveData;
         m_rewardItemUI.index = _loc1_.tenguCurAwardIndex;
         m_rewardItemUI.achieveStr = _loc1_.tenguYesterdayAchieve.toString();
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("TenguCity_AwardPanel_Mc") as MovieClip;
         this.initName();
         super.createChildren();
         updateWhenShow();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_awardItemUIVec = new Vector.<TenguAwardItemUI>();
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            m_awardItemUIVec.push(new TenguAwardItemUI(m_mainView["fla_mcAward" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_rewardItemUI = new TenguAwardItemUI(m_mainView["fla_mcAward"],0);
         m_rewardItemUI.type = 1;
      }
   }
}

