package ui.movetostop
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   
   public class MoveToStopTip extends CommonWindow
   {
      
      private var m_btnSure:F_button;
      
      public function MoveToStopTip(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         if(initialized)
         {
            return;
         }
         tabEnabled = false;
         resourceName = "MoveToStopUI";
         mainViewClass = "SJ_MoveToStop_TipUI";
         m_barType = 2;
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
         initListener();
      }
      
      override protected function closeBtn_clickHandler(param1:MouseEvent) : void
      {
         this.windowClose();
         removeListener();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnSure = new F_button(m_mainView["fla_btnSkillLevelUp"]);
      }
      
      private function initListener() : void
      {
         m_btnSure.addEventListener("click",onSure);
      }
      
      private function removeListener() : void
      {
         m_btnSure.removeEventListener("click",onSure);
      }
      
      private function onSure(param1:MouseEvent) : void
      {
         this.hide();
      }
   }
}

