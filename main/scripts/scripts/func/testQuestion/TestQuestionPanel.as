package func.testQuestion
{
   import common.php_interface.PayJs;
   import control.MoneyControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.testQuestion.ui.ChooseDepositUI;
   import func.testQuestion.ui.FinishUI;
   import func.testQuestion.ui.OhNoUI;
   import func.testQuestion.ui.OhYesUI;
   import func.testQuestion.ui.QuestionUI;
   import func.testQuestion.ui.StartToAnswerUI;
   
   public class TestQuestionPanel
   {
      
      private var m_content:MovieClip;
      
      private var m_startUI:StartToAnswerUI;
      
      private var m_questionUI:QuestionUI;
      
      private var m_ohYesUI:OhYesUI;
      
      private var m_ohNoUI:OhNoUI;
      
      private var m_endUI:FinishUI;
      
      private var m_depositUI:ChooseDepositUI;
      
      private var m_status:int;
      
      private var m_curGoldText:TextField;
      
      private var m_btnCharge:SimpleButton;
      
      private var m_isPopUp:Boolean;
      
      public function TestQuestionPanel(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_startUI = new StartToAnswerUI(m_content["fla_mcStart"] as MovieClip);
         m_questionUI = new QuestionUI(m_content["fla_mcQuestion"] as MovieClip);
         m_ohNoUI = new OhNoUI(m_content["fla_mcWrong"] as MovieClip);
         m_ohYesUI = new OhYesUI(m_content["fla_mcRight"] as MovieClip);
         m_endUI = new FinishUI(m_content["fla_mcEnd"] as MovieClip);
         var _loc1_:MovieClip = m_content["fla_mcChoose"] as MovieClip;
         _loc1_.parent.removeChild(_loc1_);
         m_depositUI = new ChooseDepositUI(_loc1_);
         m_curGoldText = m_content["fla_textGold"] as TextField;
         m_btnCharge = m_content["fla_btnCharge"] as SimpleButton;
         m_btnCharge.addEventListener("click",onCharge);
      }
      
      private function onCharge(param1:MouseEvent) : void
      {
         PayJs.ShowPayView();
      }
      
      public function updatePanel() : void
      {
         TestQuestionControl.getInstance().initMaxTimes();
         m_status = TestQuestionControl.getInstance().depositStatus;
         m_curGoldText.text = MoneyControl.getInstance().gold.toString();
         updateByStatus();
      }
      
      private function updateByStatus() : void
      {
         updateQuestionUI();
         updateStartUI();
         updateYesUI();
         updateNoUI();
         updateFinishUI();
      }
      
      private function updateYesUI() : void
      {
         if(TestQuestionControl.getInstance().showAnswer == 1)
         {
            m_ohYesUI.enable = true;
         }
         else
         {
            m_ohYesUI.enable = false;
         }
      }
      
      private function updateNoUI() : void
      {
         if(TestQuestionControl.getInstance().showAnswer == 0)
         {
            m_ohNoUI.enable = true;
         }
         else
         {
            m_ohNoUI.enable = false;
         }
      }
      
      private function updateQuestionUI() : void
      {
         if(m_status != 1 || TestQuestionControl.getInstance().showAnswer != -1)
         {
            m_questionUI.enable = false;
         }
         else
         {
            m_questionUI.enable = true;
            m_questionUI.m_quesId = TestQuestionControl.getInstance().questionId;
         }
      }
      
      private function updateStartUI() : void
      {
         if(m_status != 0 || TestQuestionControl.getInstance().showAnswer != -1)
         {
            m_startUI.enabled = false;
         }
         else
         {
            m_startUI.enabled = true;
         }
      }
      
      private function updateFinishUI() : void
      {
         if(m_status != 2 || TestQuestionControl.getInstance().showAnswer != -1)
         {
            m_endUI.enabled = false;
         }
         else
         {
            m_endUI.enabled = true;
         }
      }
      
      public function setChooseDepositVisible(param1:Boolean) : void
      {
         if(m_depositUI)
         {
            if(param1)
            {
               if(!m_depositUI.isPopUp)
               {
                  m_depositUI.show();
               }
            }
            else
            {
               m_depositUI.hide();
            }
         }
      }
      
      public function set isPopUp(param1:Boolean) : void
      {
         m_isPopUp = param1;
      }
      
      public function get isPopUp() : Boolean
      {
         return m_isPopUp;
      }
   }
}

