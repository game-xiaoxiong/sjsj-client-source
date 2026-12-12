package func.testQuestion
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class SubTestQuestionUI
   {
      
      private var m_content:MovieClip;
      
      private var m_answerNum:int;
      
      private var m_callback:Function;
      
      private var m_txtQuestion:F_label;
      
      private var m_tabBar:F_tabBar;
      
      private var m_answerList:Array;
      
      private var m_btnSubmit:F_button;
      
      public function SubTestQuestionUI(param1:MovieClip, param2:int, param3:Function = null)
      {
         super();
         m_content = param1;
         m_answerNum = param2;
         m_callback = param3;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_txtQuestion = new F_label(m_content["fla_txtQuestion"] as TextField);
         m_txtQuestion.bold = true;
         m_tabBar = new F_tabBar();
         m_answerList = [];
         _loc1_ = 1;
         while(_loc1_ <= m_answerNum)
         {
            m_tabBar.pushSimpleBtn(m_content["fla_btnSelect" + _loc1_] as SimpleButton);
            m_answerList.push(new F_label(m_content["fla_txtAnswer" + _loc1_] as TextField));
            m_answerList[_loc1_ - 1].bold = true;
            _loc1_++;
         }
         m_tabBar.addClickListener(onTabBarClick);
         m_btnSubmit = new F_button(m_content["fla_btnSubmit"] as SimpleButton);
         m_btnSubmit.addEventListener("click",onSubmit);
      }
      
      private function onTabBarClick(param1:ItemClickEvent) : void
      {
         m_btnSubmit.enabled = true;
      }
      
      private function onSubmit(param1:MouseEvent) : void
      {
         if(m_callback != null)
         {
            m_callback(m_tabBar.selectIndex);
         }
      }
      
      public function reset(param1:SubTestQuestionData) : void
      {
         var _loc2_:int = 0;
         m_btnSubmit.enabled = false;
         m_tabBar.resetSelectedButton();
         m_txtQuestion.text = param1.m_questionDescStr;
         _loc2_ = 0;
         while(_loc2_ < m_answerNum && _loc2_ < param1.m_answerVec.length)
         {
            m_answerList[_loc2_].text = param1.m_answerVec[_loc2_].toString();
            _loc2_++;
         }
         _loc2_ = int(param1.m_answerVec.length);
         while(_loc2_ < m_answerNum)
         {
            m_answerList[_loc2_].text = "";
            _loc2_++;
         }
      }
   }
}

