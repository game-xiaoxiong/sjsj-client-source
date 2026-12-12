package newFunc.chargeReward
{
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.activity.PromptMsgCanCallBack;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.tip.F_itemTip;
   
   public class ChargeRewardPanel extends CommonWindow
   {
      
      private var m_rewardPanel:RewardPanel;
      
      private var m_btnReplay:F_button;
      
      private var m_btnTip:F_itemTip;
      
      private var m_arr:Array;
      
      public function ChargeRewardPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         super.abs_initChildrenName();
         m_rewardPanel = new RewardPanel(m_mainView["fla_mcMoneyReward"] as MovieClip);
         m_btnReplay = new F_button(m_mainView["fla_btnReplay"] as SimpleButton);
         m_btnReplay.addEventListener("click",onClick);
         m_btnTip = new F_itemTip(m_mainView["fla_btnTip"]);
         m_btnTip.tipWidth = 320;
         m_btnTip.tipContent = "<font color=\'#00FF00\'> 活动介绍：</font>\n\n<font color=\'#FFFF00\'>1.</font>11月22日至28日充值的元宝列入本次活动的累计充值\n<font color=\'#FFFF00\'>2.</font>需要领取完毕当前所有档次奖励才可再入轮回\n<font color=\'#FFFF00\'>3.</font>再入轮回后，累计充值和对应的档次奖励会重置\n<font color=\'#FFFF00\'>4.</font>累计充值超过20000元宝的数额将会记入到下次轮回当中";
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc3_:int = 0;
         var _loc2_:PromptMsgCanCallBack = null;
         _loc2_ = null;
         _loc4_ = null;
         _loc2_ = null;
         if(ChargeRewardControl.getInstance().m_chargeGold >= 20000)
         {
            _loc3_ = ChargeRewardControl.getInstance().m_chargeGold - 20000;
            if(m_arr.length >= 6)
            {
               _loc4_ = "再入轮回后，累计充值和对应档次奖励会重置(此次剩余<font color=\'#00FF00\'>" + _loc3_ + "</font>元宝将会记入到下次轮回当中)";
               _loc2_ = new PromptMsgCanCallBack(_loc4_,"提示",2,confirmClickCancel);
               _loc2_.yesLabel = "确认轮回";
            }
            else
            {
               _loc4_ = "你还有奖励未领取哦";
               _loc2_ = new PromptMsgCanCallBack(_loc4_,"提示",2,confirmClickCancel1);
               _loc2_.yesLabel = "我知道了";
            }
         }
         else
         {
            _loc4_ = "需要领取完毕当前所有档次奖励才可再入轮回";
            _loc2_ = new PromptMsgCanCallBack(_loc4_,"提示",2,confirmClickCancel1);
            _loc2_.yesLabel = "我知道了";
         }
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function confirmClickCancel() : void
      {
         ChargeRewardSend.requestReplay();
      }
      
      private function confirmClickCancel1() : void
      {
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "ChargeReward";
         mainViewClass = "ChargeRewardPanel";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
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
      
      public function update() : void
      {
         if(!m_mainView)
         {
            return;
         }
         m_arr = ChargeRewardControl.getInstance().m_rewardList;
         if(m_arr != null)
         {
            m_btnReplay.addGrey(m_arr.length < 6);
         }
         m_btnReplay.visible = ChargeRewardControl.getInstance().replayType == 0;
         m_rewardPanel.update();
      }
   }
}

