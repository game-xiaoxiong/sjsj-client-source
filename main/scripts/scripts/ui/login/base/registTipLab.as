package ui.login.base
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   import flash.ui.Keyboard;
   import ui.base.AccountTextInput;
   import uiComponent.text.F_label;
   import uiComponent.text.F_textInput;
   
   public class registTipLab extends F_textInput
   {
      
      private var m_view:MovieClip;
      
      private var m_inputTip:MovieClip;
      
      private var m_errorTip:F_label;
      
      private var m_falseIcon:MovieClip;
      
      private var m_trueIcon:MovieClip;
      
      private var m_passWordLevel:MovieClip;
      
      private var m_tipWord:MovieClip;
      
      private var m_levelText:TextField;
      
      private var m_isCorrect:Boolean;
      
      private var m_isAccount:Boolean;
      
      public function registTipLab(param1:MovieClip, param2:Boolean = false)
      {
         m_view = param1;
         m_isAccount = param2;
         super(m_view["fla_textInput"]);
         this.init();
      }
      
      override public function set visible(param1:Boolean) : void
      {
         m_view.visible = param1;
      }
      
      private function init() : void
      {
         m_inputTip = m_view["fla_mcInputTip"];
         m_errorTip = new F_label(m_view["fla_textErrorTip"]);
         m_falseIcon = m_view["fla_mcFalse"];
         m_trueIcon = m_view["fla_mcTrue"];
         m_passWordLevel = m_view["fla_mcPassWordLevel"];
         m_tipWord = m_view["fla_mcPasswordTip"];
         m_levelText = m_view["fla_textPassWordLevel"];
         m_inputTip.visible = false;
         m_errorTip.visible = false;
         m_falseIcon.visible = false;
         m_trueIcon.visible = false;
         if(m_passWordLevel)
         {
            m_levelText.text = "";
            m_passWordLevel.gotoAndStop(1);
            m_passWordLevel.visible = false;
         }
         if(m_tipWord)
         {
            m_tipWord.visible = false;
         }
         m_text.addEventListener("change",this.changePos);
         m_text.addEventListener("keyDown",this.onStopBubbleHandler);
      }
      
      private function changePos(param1:Event) : void
      {
         if(m_isAccount)
         {
            dispatchEvent(new Event(AccountTextInput.CHECK_ACCOUNT));
         }
      }
      
      override protected function onStopBubbleHandler(param1:KeyboardEvent) : void
      {
         if(param1.keyCode != 27 && param1.keyCode != 13)
         {
            param1.stopPropagation();
         }
         if(!m_tipWord)
         {
            return;
         }
         if(Keyboard.capsLock)
         {
            m_tipWord.visible = true;
         }
         else
         {
            m_tipWord.visible = false;
         }
      }
      
      override protected function onFocusIn(param1:FocusEvent) : void
      {
         super.onFocusIn(param1);
         m_inputTip.visible = true;
         if(!m_tipWord)
         {
            return;
         }
         if(Keyboard.capsLock)
         {
            m_tipWord.visible = true;
         }
         else
         {
            m_tipWord.visible = false;
         }
      }
      
      override protected function onFocusOut(param1:FocusEvent) : void
      {
         super.onFocusOut(param1);
         m_inputTip.visible = false;
         if(m_tipWord)
         {
            m_tipWord.visible = false;
         }
         if(m_isAccount)
         {
            dispatchEvent(new Event(AccountTextInput.CHECK_ACCOUNT));
         }
      }
      
      public function setTip(param1:String, param2:Boolean) : void
      {
         m_errorTip.text = param1;
         m_errorTip.visible = true;
         if(m_passWordLevel)
         {
            m_passWordLevel.visible = false;
            m_levelText.text = "";
         }
         if(param2 == true)
         {
            switch(param1)
            {
               case "低":
                  m_passWordLevel.visible = true;
                  m_passWordLevel.gotoAndStop(1);
                  m_levelText.text = param1;
                  m_errorTip.text = "";
                  break;
               case "中":
                  m_passWordLevel.visible = true;
                  m_passWordLevel.gotoAndStop(2);
                  m_levelText.text = param1;
                  m_errorTip.text = "";
                  break;
               case "高":
                  m_passWordLevel.visible = true;
                  m_passWordLevel.gotoAndStop(3);
                  m_levelText.text = param1;
                  m_errorTip.text = "";
                  break;
               default:
                  m_errorTip.text = "";
            }
         }
         m_falseIcon.visible = !param2;
         m_trueIcon.visible = param2;
         m_isCorrect = param2;
      }
      
      public function isCorrect() : Boolean
      {
         return m_isCorrect;
      }
   }
}

