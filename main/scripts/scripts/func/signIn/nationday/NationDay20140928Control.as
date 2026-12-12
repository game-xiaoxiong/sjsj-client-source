package func.signIn.nationday
{
   import control.HintTextControl;
   import control.MoneyControl;
   import control.prompt.PromptWindowControl;
   import flash.utils.ByteArray;
   import func.signIn.nationday.panel.NationDay20140928HintView;
   import func.signIn.nationday.panel.NationDay20140928Panel;
   import func.signIn.nationday.protocal.NationDay20140928Callback;
   import func.signIn.nationday.protocal.NationDay20140928Send;
   import func.specialReward.SpecialRewardControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   
   public class NationDay20140928Control
   {
      
      private static var g_instance:NationDay20140928Control;
      
      private var m_funcData:NationDay20140928Data;
      
      private var m_panel:NationDay20140928Panel;
      
      private var m_hint:NationDay20140928HintView;
      
      public function NationDay20140928Control()
      {
         super();
         initData();
      }
      
      public static function getInstance() : NationDay20140928Control
      {
         if(!g_instance)
         {
            g_instance = new NationDay20140928Control();
         }
         return g_instance;
      }
      
      public function get funcData() : NationDay20140928Data
      {
         return m_funcData;
      }
      
      private function initData() : void
      {
         m_funcData = new NationDay20140928Data();
         NationDay20140928Callback.initRegesters();
         NationDay20140928Send.requestAllData();
      }
      
      public function receiveMainData(param1:ByteArray) : void
      {
         m_funcData.receiveInfo(param1);
         if(m_panel)
         {
            m_panel.readyToUpdateWhenMainData();
         }
         if(m_funcData.rewardStatus == 1 || m_funcData.darkStarIndex != 0)
         {
            if(m_hint)
            {
               m_hint.hide();
            }
            TopButtonControl.getInstance().removeDynamicButton(44);
            SpecialRewardControl.getInstance().updateCount(33,0);
         }
         else
         {
            SpecialRewardControl.getInstance().updateCount(33,1);
         }
      }
      
      public function receiveStartGame() : void
      {
         PromptControl.getInstance().autoDestroyText("开始游戏");
         if(m_funcData.animationStatus == 1)
         {
            m_funcData.animationStatus = 2;
            if(m_panel)
            {
               m_panel.readyToUpdateWhenMainData();
            }
         }
         SpecialRewardControl.getInstance().updateCount(33,0);
      }
      
      public function receiveChangeCard() : void
      {
         PromptControl.getInstance().autoDestroyText("换牌成功");
         if(m_funcData.animationStatus == 1)
         {
            m_funcData.animationStatus = 4;
            if(m_panel)
            {
               m_panel.readyToUpdateWhenMainData();
            }
         }
      }
      
      public function receiveSubmitSuccess() : void
      {
         PromptControl.getInstance().autoDestroyText("结算成功");
         m_funcData.showReward();
      }
      
      public function requestBuyStar() : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         if(m_funcData.checkActivityStatus() == 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("活动尚未开始");
            return;
         }
         var _loc1_:int = m_funcData.darkStarIndex;
         if(_loc1_ == 0)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("你没有需要补充的彼岸花");
         }
         else
         {
            _loc3_ = "你确定花费10元宝补充第" + _loc1_ + "天的彼岸花吗？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统提示",4,confirmToBuyStar);
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
      }
      
      private function confirmToBuyStar() : void
      {
         if(MoneyControl.getInstance().gold < 10)
         {
            HintTextControl.getInstance().showMsgById(903);
            return;
         }
         NationDay20140928Send.requestBuyStar(m_funcData.darkStarIndex);
      }
      
      public function requestGetStarReward() : void
      {
         if(CommonUtils.checkBagEnoughWithNum(1,0))
         {
            NationDay20140928Send.requestGetStarReward();
         }
      }
      
      public function openPanel() : void
      {
         if(!m_panel)
         {
            m_panel = new NationDay20140928Panel();
         }
         m_panel.show();
         NationDay20140928Send.requestAllData();
      }
      
      public function openHint() : void
      {
         if(!m_hint)
         {
            m_hint = new NationDay20140928HintView();
         }
         m_hint.show();
      }
   }
}

