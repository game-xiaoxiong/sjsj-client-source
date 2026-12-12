package uiComponent.text
{
   import cfg.Global;
   import flash.events.FocusEvent;
   import flash.events.KeyboardEvent;
   import flash.events.MouseEvent;
   import flash.system.IME;
   import flash.text.TextField;
   import flash.ui.Keyboard;
   
   public class F_textInput extends F_textBase
   {
      
      private var m_editable:Boolean = true;
      
      private var m_textAlign:String;
      
      public function F_textInput(param1:TextField)
      {
         super(param1);
         addEventListener(MouseEvent.MOUSE_DOWN,this.downHandler);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_text.addEventListener(FocusEvent.FOCUS_IN,this.onFocusIn);
         m_text.addEventListener(FocusEvent.FOCUS_OUT,this.onFocusOut);
         m_text.addEventListener(KeyboardEvent.KEY_DOWN,this.onStopBubbleHandler);
      }
      
      protected function onStopBubbleHandler(param1:KeyboardEvent) : void
      {
         if(param1.keyCode != Keyboard.ESCAPE && param1.keyCode != Keyboard.ENTER)
         {
            param1.stopPropagation();
         }
      }
      
      private function downHandler(param1:MouseEvent) : void
      {
         this.sem_textocus(true);
      }
      
      public function get displayAsPassword() : Boolean
      {
         return m_text.displayAsPassword;
      }
      
      public function set displayAsPassword(param1:Boolean) : void
      {
         m_text.displayAsPassword = param1;
      }
      
      public function get maxChars() : int
      {
         return m_text.maxChars;
      }
      
      public function set maxChars(param1:int) : void
      {
         m_text.maxChars = param1;
      }
      
      public function get restrict() : String
      {
         return m_text.restrict;
      }
      
      public function set restrict(param1:String) : void
      {
         m_text.restrict = param1;
      }
      
      public function get selectionBeginIndex() : int
      {
         return m_text.selectionBeginIndex;
      }
      
      public function get selectionEndIndex() : int
      {
         return m_text.selectionEndIndex;
      }
      
      public function setSelection(param1:int, param2:int) : void
      {
         this.sem_textocus(true);
         m_text.setSelection(param1,param2);
      }
      
      public function sem_textocus(param1:Boolean) : void
      {
         if(param1)
         {
            Global.g_Stage.focus = m_text;
         }
         else
         {
            Global.g_Stage.focus = null;
         }
      }
      
      protected function onFocusIn(param1:FocusEvent) : void
      {
         IME.enabled = true;
      }
      
      protected function onFocusOut(param1:FocusEvent) : void
      {
         IME.enabled = false;
      }
   }
}

