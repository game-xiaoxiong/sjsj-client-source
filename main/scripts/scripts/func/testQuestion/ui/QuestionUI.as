package func.testQuestion.ui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.testQuestion.SubTestQuestionData;
   import func.testQuestion.TestQuestionControl;
   import func.testQuestion.TestQuestionData;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.tip.F_itemTip;
   import wx.events.ItemClickEvent;
   
   public class QuestionUI
   {
      
      public var m_content:MovieClip;
      
      private var m_questionText:TextField;
      
      private var m_answerVec:Vector.<TextField>;
      
      private var m_answerBtnVec:Vector.<SimpleButton>;
      
      private var m_buttonTipMc:F_itemTip;
      
      private var m_sendAnswerBtn:F_button;
      
      private var m_tabBar:F_tabBar;
      
      private var _m_quesId:int;
      
      private var m_hintText:TextField;
      
      private var m_depositHint:DepositBtn;
      
      public function QuestionUI(param1:MovieClip)
      {
         var _loc2_:int = 0;
         super();
         m_tabBar = new F_tabBar();
         m_answerVec = new Vector.<TextField>();
         m_answerBtnVec = new Vector.<SimpleButton>();
         m_content = param1;
         m_buttonTipMc = new F_itemTip(m_content["fla_confirmMc"] as MovieClip);
         m_questionText = m_content["fla_textQuestion"] as TextField;
         m_sendAnswerBtn = new F_button(m_content["fla_confirmMc"]["fla_btnConfirm"] as SimpleButton);
         m_sendAnswerBtn.enabled = false;
         m_buttonTipMc.tipContent = "请先选择答案";
         m_hintText = m_content["fla_textTitle"] as TextField;
         m_depositHint = new DepositBtn(m_content["fla_mcPay"] as MovieClip);
         _loc2_ = 1;
         while(_loc2_ <= 2)
         {
            m_answerBtnVec.push(m_content["fla_btnSelected" + _loc2_] as SimpleButton);
            m_answerVec.push(m_content["fla_textAnswer" + _loc2_] as TextField);
            m_tabBar.pushSimpleBtn(m_answerBtnVec[_loc2_ - 1]);
            _loc2_++;
         }
         m_tabBar.addClickListener(onTabBarClick);
         m_sendAnswerBtn.addEventListener("click",onSendAns);
      }
      
      protected function onSendAns(param1:MouseEvent) : void
      {
         TestQuestionControl.getInstance().requestAnswer(m_tabBar.selectIndex);
      }
      
      private function onTabBarClick(param1:ItemClickEvent) : void
      {
         m_sendAnswerBtn.enabled = true;
         m_buttonTipMc.tipContent = "点击答题";
      }
      
      public function get m_quesId() : int
      {
         return _m_quesId;
      }
      
      public function set m_quesId(param1:int) : void
      {
         _m_quesId = param1;
         var _loc2_:SubTestQuestionData = TestQuestionData.getInstance().m_testDic.getValue(m_quesId) as SubTestQuestionData;
         m_questionText.text = _loc2_.m_questionDescStr;
         updateTheAnswer(_loc2_.m_answerVec);
      }
      
      private function updateTheAnswer(param1:Vector.<String>) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            m_answerVec[_loc2_].text = param1[_loc2_];
            _loc2_++;
         }
         _loc3_ = int(param1.length);
         while(_loc3_ < 2)
         {
            m_answerVec[_loc3_].visible = false;
            m_answerBtnVec[_loc3_].visible = false;
            _loc3_++;
         }
      }
      
      public function set enable(param1:Boolean) : void
      {
         if(param1)
         {
            m_content.visible = true;
            m_hintText.text = "第" + TestQuestionControl.getInstance().dailyTimes + "次答题押金：";
            m_depositHint.m_goldNum = TestQuestionControl.getInstance().lastDeposit;
         }
         else
         {
            m_content.visible = false;
            m_tabBar.resetSelectedButton();
            m_sendAnswerBtn.enabled = false;
            m_buttonTipMc.tipContent = "请先选择答案";
         }
      }
   }
}

