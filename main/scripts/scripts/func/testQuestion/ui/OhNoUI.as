package func.testQuestion.ui
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.text.TextField;
   import func.testQuestion.TestQuestionControl;
   import uiComponent.button.F_buttonWithTip;
   
   public class OhNoUI
   {
      
      private var m_content:MovieClip;
      
      private var m_returnGoldText:TextField;
      
      private var m_confirmBtn:F_buttonWithTip;
      
      private var m_returnGold:int;
      
      public function OhNoUI(param1:MovieClip)
      {
         super();
         m_content = param1;
         m_content.visible = false;
         m_returnGoldText = m_content["fla_textGold"] as TextField;
         m_confirmBtn = new F_buttonWithTip(m_content["fla_btnConfirm"] as SimpleButton);
         m_confirmBtn.addEventListener("click",onConfirm);
         m_confirmBtn.tipContent = "不要灰心，再接再厉哦~";
      }
      
      protected function onConfirm(param1:Event) : void
      {
         TestQuestionControl.getInstance().showAnswer = -1;
         TestQuestionControl.getInstance().updatePanel();
      }
      
      public function set enable(param1:Boolean) : void
      {
         if(param1)
         {
            m_content.visible = true;
            m_returnGoldText.text = TestQuestionControl.getInstance().goldReturn + "元宝";
         }
         else
         {
            m_content.visible = false;
         }
      }
   }
}

