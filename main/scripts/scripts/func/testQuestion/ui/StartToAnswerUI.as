package func.testQuestion.ui
{
   import common.php_interface.PayJs;
   import control.MoneyControl;
   import control.prompt.PromptWindowControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.testQuestion.TestQuestionControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_tabBar;
   
   public class StartToAnswerUI
   {
      
      private var m_content:MovieClip;
      
      private var m_payBtnVec:Vector.<DepositBtn>;
      
      private var m_tabBar:F_tabBar;
      
      private var m_curDeposit:int;
      
      private var m_hintText:TextField;
      
      private var m_btnAnswer:SimpleButton;
      
      public function StartToAnswerUI(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_tabBar = new F_tabBar();
         m_payBtnVec = new Vector.<DepositBtn>();
         _loc1_ = 1;
         while(_loc1_ <= 1)
         {
            m_payBtnVec.push(new DepositBtn(m_content["fla_mcPay" + _loc1_] as MovieClip));
            m_tabBar.pushSimpleBtn(m_payBtnVec[_loc1_ - 1].m_selectBtn);
            _loc1_++;
         }
         m_btnAnswer = m_content["fla_btnConfirm"] as SimpleButton;
         m_btnAnswer.addEventListener("click",onGoAnswer);
         m_hintText = m_content["fla_textTitle"] as TextField;
      }
      
      private function init() : void
      {
         var _loc1_:int = 0;
         m_tabBar.clearSelectItem();
         var _loc2_:Vector.<int> = TestQuestionControl.getInstance().m_curDeposit;
         _loc1_ = 0;
         while(_loc1_ < 1)
         {
            m_payBtnVec[_loc1_].m_goldNum = _loc2_[_loc1_];
            _loc1_++;
         }
         m_hintText.text = "第" + (TestQuestionControl.getInstance().dailyTimes + 1) + "次答题押金：";
      }
      
      private function onGoAnswer(param1:MouseEvent) : void
      {
         var _loc5_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         var _loc4_:Vector.<int> = TestQuestionControl.getInstance().m_curDeposit;
         var _loc2_:int = _loc4_[0];
         if(_loc2_ > MoneyControl.getInstance().gold)
         {
            _loc5_ = "本次答题需要缴纳押金" + _loc2_ + "元宝";
            _loc3_ = new PromptMsgCanCallBack(_loc5_,"系统提示",4);
            _loc3_.yesLabel = "立即充值";
            _loc3_.noLabel = "取消";
            _loc3_.yesCallBack = PayJs.ShowPayView;
            _loc3_.tipContent = "您的元宝不足";
            PromptWindowControl.getInstance().prompt(_loc3_);
            return;
         }
         PromptControl.getInstance().autoDestroyText("缴纳押金" + _loc2_ + "元宝，答题完毕后全数返回");
         TestQuestionControl.getInstance().startToTest(1,m_curDeposit);
      }
      
      public function set enabled(param1:Boolean) : void
      {
         m_content.visible = param1;
         if(param1)
         {
            init();
         }
      }
   }
}

