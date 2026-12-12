package func.childrensday.fashion
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.childrensday.ChildrensDayModule;
   import func.mallActivity.MallMainViewControl;
   import uiComponent.button.F_button;
   
   public class FashionAdvertisementPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_btnGo:F_button;
      
      public function FashionAdvertisementPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_btnGo = new F_button(m_content["fla_btnGo"] as SimpleButton);
         m_btnGo.addEventListener("click",onGO);
      }
      
      private function onGO(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openToTab(1,1);
         ChildrensDayModule.getInstance().closePanel();
      }
      
      public function refresh() : void
      {
      }
      
      public function set visible(param1:Boolean) : void
      {
         m_content.visible = param1;
      }
   }
}

