package func.fishGame.ui
{
   import func.fishGame.FishGameControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.text.F_label;
   import utils.easing.TweenUtil;
   
   public class GameDialogPassTip extends CommonWindow
   {
      
      private var m_txtTip:F_label;
      
      public function GameDialogPassTip()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtTip = new F_label(m_mainView["fla_txtPassTip"]);
         m_txtTip.bold = true;
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FishGame";
         mainViewClass = "FishGame_PassDialog";
         hasMask = false;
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
         m_txtTip.text = FishGameControl.getInstance().getPassText() + "\n" + "目标分：" + FishGameControl.getInstance().funcData.passConfigItem.score.toString();
         TweenUtil.tweenTo(m_mainView,2,{
            "alpha":0,
            "onComplete":disappear
         });
      }
      
      private function disappear(param1:Object) : void
      {
         this.hide();
         FishGameControl.getInstance().startGame(FishGameControl.getInstance().funcData.currentPass);
         FishGameControl.getInstance().initFish = true;
         m_mainView.alpha = 1;
      }
   }
}

