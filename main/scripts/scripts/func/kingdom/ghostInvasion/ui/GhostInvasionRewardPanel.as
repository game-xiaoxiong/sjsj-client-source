package func.kingdom.ghostInvasion.ui
{
   import cfg.Global;
   import flash.display.MovieClip;
   import func.kingdom.ghostInvasion.GhostInvasionControl;
   import uiComponent.window.F_window;
   
   public class GhostInvasionRewardPanel extends F_window
   {
      
      private var m_awardItemUIVec:Vector.<AwardItemUI>;
      
      private var m_exploitsItemUI:ExploitsItemUI;
      
      public function GhostInvasionRewardPanel()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = true;
         m_barType = 2;
         m_resourceList = ["InvasionRewardPanel"];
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
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("InvasionRewardPanel_MainView_Mc") as MovieClip;
         this.initName();
         m_mainView.x = stage.width / 2 - m_mainView.width / 2;
         m_mainView.y = stage.height / 2 - m_mainView.height / 2;
         super.createChildren();
         updateWhenShow();
      }
      
      private function updateWhenShow() : void
      {
         GhostInvasionControl.getInstance().requestWarData();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_awardItemUIVec = new Vector.<AwardItemUI>();
         m_exploitsItemUI = new ExploitsItemUI(m_mainView["fla_mcMainItem"]);
         _loc1_ = 1;
         while(_loc1_ <= 5)
         {
            m_awardItemUIVec.push(new AwardItemUI(m_mainView["fla_rewardItem" + _loc1_],6 - _loc1_));
            _loc1_++;
         }
      }
      
      public function updateWhenProtocal() : void
      {
         if(!this.m_loadCompleted || !this.isPopUp)
         {
            return;
         }
         m_exploitsItemUI.updateWhenProtocal();
      }
   }
}

