package func.secretShop.ui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   
   public class SecretShopGuidePanel extends CommonWindow
   {
      
      private var m_btnGoNow:SimpleButton;
      
      public function SecretShopGuidePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnGoNow = m_mainView["fla_btnGoNow"];
         m_btnGoNow.addEventListener("click",onGoNowClick);
      }
      
      private function onGoNowClick(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SecretShopGuidePanel";
         mainViewClass = "SecretShopGuidePanel_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

