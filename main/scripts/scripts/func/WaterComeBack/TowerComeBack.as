package func.WaterComeBack
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   
   public class TowerComeBack extends CommonWindow
   {
      
      private var m_btnConfirm:SimpleButton;
      
      public function TowerComeBack(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnConfirm = m_mainView["fla_btnConfirm"];
         m_btnConfirm.addEventListener("click",onMouseClick);
      }
      
      private function onMouseClick(param1:MouseEvent) : void
      {
         this.hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "TowerComeBack";
         mainViewClass = "TowerComeBack_MainView_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenHide() : void
      {
         super.updateWhenHide();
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

