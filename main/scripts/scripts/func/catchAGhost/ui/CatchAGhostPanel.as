package func.catchAGhost.ui
{
   import control.DelayManage;
   import control.prompt.PromptWindowControl;
   import func.catchAGhost.CatchAGhostControl;
   import func.catchAGhost.data.CatchAGhostData;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import ui.prompt.PromptControl;
   
   public class CatchAGhostPanel extends CommonWindow
   {
      
      private var m_exchangePanel:CatchGhostExchangeView;
      
      private var m_gamePanel:CatchGhostGameView;
      
      private var m_funcData:CatchAGhostData;
      
      public function CatchAGhostPanel()
      {
         super();
      }
      
      override protected function abs_addInit() : void
      {
         super.abs_addInit();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_mainView.x = 650;
         m_mainView.y = 250;
         m_funcData = CatchAGhostControl.getInstance().funcData;
         m_gamePanel = new CatchGhostGameView(m_mainView["fla_mcGamePanel"],this,0);
         m_exchangePanel = new CatchGhostExchangeView(m_mainView["fla_mcExchange"],this,0);
         m_funcData.curArea = 1;
         m_funcData.isInMap = false;
         CatchAGhostControl.getInstance().updateExchangeItem();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "CatchGhost";
         mainViewClass = "CatchGhost_CAView_Mc";
      }
      
      override protected function abs_removeInit() : void
      {
         super.abs_removeInit();
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function windowClose() : void
      {
         var _loc2_:String = null;
         var _loc1_:PromptMsgCanCallBack = null;
         if(m_funcData.isInMap)
         {
            _loc2_ = "你还有剩余步数\n下次打开将会继续当次游戏";
            _loc1_ = new PromptMsgCanCallBack(_loc2_,"系统提示",4);
            _loc1_.yesLabel = "确认";
            _loc1_.yesCallBack = onClose;
            _loc1_.noLabel = "取消";
            PromptWindowControl.getInstance().prompt(_loc1_);
         }
         else
         {
            super.windowClose();
         }
      }
      
      private function onClose() : void
      {
         super.windowClose();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         if(m_funcData.isInMap)
         {
            if(m_funcData.leftStep == 0 || m_funcData.gridFlagArr.length >= 25)
            {
               DelayManage.getInstance().doDelay(2000,CatchAGhostControl.getInstance().openRewardPanel);
            }
            m_exchangePanel.visible = false;
            m_gamePanel.visible = true;
            m_gamePanel.abs_update();
         }
         else
         {
            m_exchangePanel.visible = true;
            m_exchangePanel.abs_update();
            m_gamePanel.visible = false;
         }
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         if(m_funcData.isProtocalReady)
         {
            if(m_funcData.isInMap)
            {
               PromptControl.getInstance().autoDestroyText("继续上次游戏");
            }
         }
         CatchAGhostControl.getInstance().requestMainData();
      }
      
      public function updateExchangeItems() : void
      {
         m_exchangePanel.abs_update();
      }
      
      public function selectArea(param1:int) : void
      {
         m_exchangePanel.selectArea(param1);
      }
   }
}

