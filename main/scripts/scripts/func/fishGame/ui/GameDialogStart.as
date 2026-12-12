package func.fishGame.ui
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.fishGame.FishGameControl;
   import ui.commonComponent.CommonWindow;
   
   public class GameDialogStart extends CommonWindow
   {
      
      private var m_btnStart:SimpleButton;
      
      private var m_txtLeaveTime:TextField;
      
      public function GameDialogStart()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_btnStart = m_mainView["fla_btnStart"];
         m_txtLeaveTime = m_mainView["fla_txtLeaveTime"];
         this.updateCount();
         m_btnStart.addEventListener("click",onStart);
      }
      
      protected function onStart(param1:MouseEvent) : void
      {
         this.hide();
         FishGameControl.getInstance().openGameDialog("tip");
         if(FishGameControl.getInstance().funcData.gameStatus == 3)
         {
            FishGameControl.getInstance().initFish = false;
            FishGameControl.getInstance().continueGame();
         }
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FishGame";
         mainViewClass = "FishGame_StartDialog";
         hasMask = true;
      }
      
      override public function windowClose() : void
      {
         super.windowClose();
         FishGameControl.getInstance().getMainView().hide();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
         m_txtLeaveTime.text = FishGameControl.getInstance().getLeaveTime().toString();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         m_txtLeaveTime.text = FishGameControl.getInstance().getLeaveTime().toString();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         m_txtLeaveTime.text = FishGameControl.getInstance().getLeaveTime().toString();
      }
      
      public function updateCount() : void
      {
         if(m_txtLeaveTime)
         {
            m_txtLeaveTime.text = FishGameControl.getInstance().getLeaveTime().toString();
         }
      }
   }
}

