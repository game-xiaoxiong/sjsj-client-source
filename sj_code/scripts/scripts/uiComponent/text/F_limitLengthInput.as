package uiComponent.text
{
   import flash.events.Event;
   import flash.text.TextField;
   
   public class F_limitLengthInput extends F_textInput
   {
      
      private var m_limitLength:int = 0;
      
      public function F_limitLengthInput(param1:TextField)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_text.addEventListener(Event.CHANGE,this.onTextChangeHandler);
      }
      
      private function onTextChangeHandler(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:String = "";
         while(_loc4_ < m_text.text.length)
         {
            _loc3_ += 1;
            if(_loc3_ > this.m_limitLength)
            {
               break;
            }
            _loc2_ += m_text.text.charAt(_loc4_);
            _loc4_++;
         }
         m_text.text = _loc2_;
         if(m_text.caretIndex == m_text.length)
         {
            m_text.setSelection(0,0);
            m_text.setSelection(m_text.length,m_text.length);
         }
         dispatchEvent(new Event(Event.CHANGE));
      }
      
      public function set limitLength(param1:int) : void
      {
         this.m_limitLength = param1;
      }
      
      public function validateEmpty() : Boolean
      {
         if(m_text.text == "")
         {
            return true;
         }
         return false;
      }
      
      public function validateWhiteSpace() : Boolean
      {
         if(m_text.text.indexOf(" ") != -1)
         {
            return true;
         }
         return false;
      }
   }
}

