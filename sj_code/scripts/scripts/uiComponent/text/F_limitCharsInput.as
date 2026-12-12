package uiComponent.text
{
   import flash.events.Event;
   import flash.text.TextField;
   
   public class F_limitCharsInput extends F_textInput
   {
      
      private var m_limitChars:int = 0;
      
      private var m_limitEnter:Boolean;
      
      public function F_limitCharsInput(param1:TextField)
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
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:String = m_text.text;
         if(this.m_limitEnter)
         {
            _loc2_ = decodeURI(encodeURI(_loc2_).split("%0D").join(""));
         }
         var _loc3_:String = "";
         while(_loc5_ < _loc2_.length)
         {
            if(_loc2_.charCodeAt(_loc5_) > 255)
            {
               _loc4_ += 2;
            }
            else
            {
               _loc4_ += 1;
            }
            if(_loc4_ > this.m_limitChars)
            {
               break;
            }
            _loc3_ += _loc2_.charAt(_loc5_);
            _loc5_++;
         }
         m_text.text = _loc3_;
         if(m_text.caretIndex == m_text.length)
         {
            m_text.setSelection(0,0);
            m_text.setSelection(m_text.length,m_text.length);
         }
         dispatchEvent(new Event(Event.CHANGE));
      }
      
      public function set limitChars(param1:int) : void
      {
         this.m_limitChars = param1;
      }
      
      public function set limitEnter(param1:Boolean) : void
      {
         this.m_limitEnter = param1;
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

