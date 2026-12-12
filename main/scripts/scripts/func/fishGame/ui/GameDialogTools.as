package func.fishGame.ui
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.fishGame.FishGameControl;
   import ui.commonComponent.CommonWindow;
   
   public class GameDialogTools extends CommonWindow
   {
      
      private var m_mcToolItemVec:Vector.<ToolItem> = new Vector.<ToolItem>();
      
      private var m_btnNext:SimpleButton;
      
      public function GameDialogTools()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnNext = m_mainView["fla_btnNextPass"];
         m_btnNext.addEventListener("click",onNext);
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_mcToolItemVec.push(new ToolItem(m_mainView["fla_mcTooItem" + _loc1_],_loc1_));
            _loc1_++;
         }
      }
      
      protected function onNext(param1:MouseEvent) : void
      {
         this.hide();
         FishGameControl.getInstance().openGameDialog("tip");
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FishGame";
         mainViewClass = "FishGame_ToolDialog";
         hasMask = true;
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
         var _loc1_:int = 0;
         super.updateWhenShow();
         _loc1_ = 0;
         while(_loc1_ < m_mcToolItemVec.length)
         {
            m_mcToolItemVec[_loc1_].updateScoreText();
            _loc1_++;
         }
      }
   }
}

