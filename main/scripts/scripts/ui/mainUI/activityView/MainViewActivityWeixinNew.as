package ui.mainUI.activityView
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonWindow;
   
   public class MainViewActivityWeixinNew extends CommonWindow
   {
      
      public function MainViewActivityWeixinNew(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "SJ_Activity_WeixinNew_Res";
         mainViewClass = "SJ_Activity_WeixinNew_Res_Mc";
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

