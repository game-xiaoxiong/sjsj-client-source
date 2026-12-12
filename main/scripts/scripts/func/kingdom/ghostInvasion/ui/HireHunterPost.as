package func.kingdom.ghostInvasion.ui
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.kingdom.KingdomModule;
   import uiComponent.window.F_window;
   
   public class HireHunterPost extends F_window
   {
      
      public function HireHunterPost()
      {
         super();
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = true;
         m_barType = 2;
         m_resourceList = ["HireHunter"];
      }
      
      override public function show() : void
      {
         super.show();
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("HireHunter_Post_Mc") as MovieClip;
         this.initName();
         m_mainView.x = stage.width / 2 - m_mainView.width / 2;
         m_mainView.y = stage.height / 2 - m_mainView.height / 2;
         super.createChildren();
      }
      
      private function initName() : void
      {
         var _loc1_:SimpleButton = m_mainView["fla_btnGo"];
         _loc1_.addEventListener("click",onBtnClick);
      }
      
      protected function onBtnClick(param1:MouseEvent) : void
      {
         this.hide();
         KingdomModule.getInstance().openPanel();
      }
   }
}

