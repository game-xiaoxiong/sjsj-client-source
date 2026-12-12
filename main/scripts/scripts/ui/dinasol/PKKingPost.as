package ui.dinasol
{
   import cfg.Global;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.room.PKKing.PKKingControl;
   import uiComponent.window.F_window;
   
   public class PKKingPost extends F_window
   {
      
      public function PKKingPost(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         moveable = true;
         m_barType = 2;
         m_resourceList = ["PKKingUI"];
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
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_pkking_main") as MovieClip;
         this.initName();
         super.createChildren();
      }
      
      private function initName() : void
      {
         var _loc1_:SimpleButton = m_mainView["fla_btnEnterCity"];
         _loc1_.addEventListener("click",onOpenPK);
      }
      
      public function onOpenPK(param1:MouseEvent) : void
      {
         this.hide();
         PKKingControl.getInstance().enterPKKingRoom();
      }
   }
}

