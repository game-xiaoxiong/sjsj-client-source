package func.hell.hellDoor.ui
{
   import flash.display.MovieClip;
   import ui.commonComponent.CommonShakeMc;
   import ui.commonComponent.CommonWindow;
   import utils.DisplayObjectUtils;
   
   public class HellDoorShakeMc extends CommonWindow
   {
      
      private var m_shakeMc:CommonShakeMc;
      
      public function HellDoorShakeMc(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_shakeMc = new CommonShakeMc(m_mainView,true);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HellDoor";
         mainViewClass = "HellDoor_Shake_Mc";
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
         m_shakeMc.startShake(0);
      }
      
      private function onEndShake() : void
      {
         if(m_shakeMc)
         {
            m_shakeMc.stopShake();
            this.hide();
            DisplayObjectUtils.stopMovieClip(m_mainView);
         }
      }
      
      public function stopShake() : void
      {
         onEndShake();
      }
   }
}

