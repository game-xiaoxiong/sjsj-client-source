package func.fishGame.ui
{
   import control.prompt.PromptWindowControl;
   import func.fishGame.FishGameControl;
   import func.fishGame.data.FishGameData;
   import func.fishGame.data.PassConfigData;
   import func.fishGame.data.PassConfigDataItem;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class GameDialogMenghuo extends CommonWindow
   {
      
      private var m_txtTip:F_label;
      
      private var m_grid1:F_absGrid;
      
      private var m_grid2:F_absGrid;
      
      private var m_rewardPass:int;
      
      public function GameDialogMenghuo()
      {
         super();
      }
      
      public function set rewardPass(param1:int) : void
      {
         m_rewardPass = param1;
      }
      
      override public function windowClose() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         super.windowClose();
         if(FishGameControl.getInstance().checkTimeEnable())
         {
            FishGameControl.getInstance().funcData.currentPass = 0;
            FishGameControl.getInstance().openGameDialog("start");
         }
         else
         {
            _loc2_ = "看着成色姣好的炎魂结晶，程普咧牙大笑回营地休息。";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"大丰收",3,closePanel);
            _loc1_.yesLabel = "确认";
            _loc1_.tipContent = "今天次数已用完，请明天再来";
            _loc1_.closeCallBack = closePanel;
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
      }
      
      private function closePanel() : void
      {
         FishGameControl.getInstance().getMainView().hide();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_txtTip = new F_label(m_mainView["fla_txtTip"]);
         m_grid1 = new F_absGrid(1,m_mainView["fla_grid1"]);
         m_grid2 = new F_absGrid(2,m_mainView["fla_grid2"]);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "FishGame";
         mainViewClass = "FishGame_MenghuoDialog";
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
         super.updateWhenShow();
         if(m_rewardPass > 1)
         {
            m_txtTip.text = "你本次通过了" + FishGameControl.getInstance().getPassText(m_rewardPass - 1);
         }
         else
         {
            m_txtTip.text = "你本次没有通过第一关";
         }
         var _loc1_:FishGameData = FishGameControl.getInstance().funcData;
         var _loc2_:PassConfigDataItem = PassConfigData.getInstance().getItem(m_rewardPass);
         m_grid1.addOrUpdateIcon(_loc2_.rewardVec[0]);
         m_grid2.addOrUpdateIcon(_loc2_.rewardVec[1]);
      }
   }
}

