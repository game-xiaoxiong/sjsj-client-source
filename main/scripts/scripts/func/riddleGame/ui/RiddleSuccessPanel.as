package func.riddleGame.ui
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.riddleGame.RiddleGameControl;
   import ui.commonComponent.CommonWindow;
   
   public class RiddleSuccessPanel extends CommonWindow
   {
      
      private var m_btnReward:SimpleButton;
      
      private var m_btnClose:SimpleButton;
      
      public function RiddleSuccessPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnReward = m_mainView["fla_btnReward"];
         m_btnClose = m_mainView["fla_btnClose1"];
         m_btnClose.addEventListener("click",onClose);
         m_btnReward.addEventListener("click",onReward);
      }
      
      protected function onClose(param1:MouseEvent) : void
      {
         this.windowClose();
      }
      
      protected function onReward(param1:MouseEvent) : void
      {
         m_btnReward.visible = false;
         RiddleGameControl.getInstance().requestRiddleReward();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "Riddle";
         mainViewClass = "Riddle_Success_Panel";
         hasMask = true;
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         if(RiddleGameControl.getInstance().riddleTime < 1)
         {
            m_btnClose.visible = false;
            m_btnReward.visible = true;
         }
         else
         {
            m_btnClose.visible = true;
            m_btnReward.visible = false;
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         RiddleGameControl.getInstance().closeGamePanel();
      }
   }
}

