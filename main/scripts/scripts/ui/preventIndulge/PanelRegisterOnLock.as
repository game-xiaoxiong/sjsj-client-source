package ui.preventIndulge
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.events.MouseEvent;
   
   public class PanelRegisterOnLock extends PanelRegister
   {
      
      public function PanelRegisterOnLock()
      {
         super();
         this.layer = 10;
      }
      
      override protected function onClose(param1:MouseEvent) : void
      {
         windowClose();
      }
      
      override public function get orgParent() : DisplayObjectContainer
      {
         return Global.g_SceneManager.LayerTop;
      }
      
      override public function windowClose() : void
      {
         this.hide();
      }
   }
}

