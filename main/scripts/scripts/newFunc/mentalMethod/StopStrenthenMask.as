package newFunc.mentalMethod
{
   import flash.display.SimpleButton;
   import ui.commonComponent.CommonWindow;
   
   public class StopStrenthenMask extends CommonWindow
   {
      
      private var m_btnStopStrenthen:SimpleButton;
      
      public function StopStrenthenMask()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
      }
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "MentalMethod_Res";
         mainViewClass = "MentalMethod_Mask_Mc";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
         MentalMethodControl.getInstance()._isUpState = false;
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
   }
}

