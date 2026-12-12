package ui.login.base
{
   import flash.display.MovieClip;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.ui.Keyboard;
   import uiComponent.text.F_limitCharsInput;
   
   public class PasswordInput extends F_limitCharsInput
   {
      
      private var m_view:MovieClip;
      
      private var m_tipWord:MovieClip;
      
      public function PasswordInput(param1:MovieClip)
      {
         m_view = param1;
         super(m_view["fla_textInput"]);
         m_tipWord = m_view["fla_mcPasswordTip"];
         m_tipWord.visible = false;
      }
      
      override protected function onStopBubbleHandler(param1:KeyboardEvent) : void
      {
         super.onStopBubbleHandler(param1);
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
         m_tipWord.visible = false;
      }
   }
}

