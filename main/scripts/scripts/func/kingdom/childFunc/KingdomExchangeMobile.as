package func.kingdom.childFunc
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.exChange.ExChangeControl;
   
   public class KingdomExchangeMobile extends KingdomStuffItem
   {
      
      private var m_btnMobile:SimpleButton;
      
      public function KingdomExchangeMobile()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnMobile = m_content["fla_btnExchangeMobile"];
         m_btnMobile.addEventListener("click",onClickMobile);
         m_content.x = 800;
         m_content.y = 10;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         m_resourceName = "KingdomStuff";
         m_mainViewClassName = "KingdomStuff_Mobile_Mc";
      }
      
      private function onClickMobile(param1:MouseEvent) : void
      {
         ExChangeControl.getInstance().openMoilbePanel();
      }
   }
}

