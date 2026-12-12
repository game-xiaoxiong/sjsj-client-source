package ui.base
{
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   
   public class LimitCharsInput extends XyTextInput
   {
      
      private var m_limitChars:int = 0;
      
      public function LimitCharsInput()
      {
         super();
         tf.addEventListener("keyDown",this.onStopBubbleHandler);
         tf.addEventListener("change",this.onTextChangeHandler);
      }
      
      private function onStopBubbleHandler(param1:KeyboardEvent) : void
      {
         if(param1.keyCode != 27 && param1.keyCode != 13)
         {
            param1.stopPropagation();
         }
      }
      
      private function onTextChangeHandler(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:String = "";
         while(_loc4_ < tf.text.length)
         {
            if(tf.text.charCodeAt(_loc4_) > 255)
            {
               _loc3_ += 2;
            }
            else
            {
               _loc3_ += 1;
            }
            if(_loc3_ > this.m_limitChars)
            {
               break;
            }
            _loc2_ += tf.text.charAt(_loc4_);
            _loc4_++;
         }
         tf.text = _loc2_;
         if(tf.caretIndex == tf.length)
         {
            tf.setSelection(0,0);
            tf.setSelection(tf.length,tf.length);
         }
         dispatchEvent(new Event("change"));
      }
      
      public function set limitChars(param1:int) : void
      {
         this.m_limitChars = param1;
      }
      
      public function validateEmpty() : Boolean
      {
         if(tf.text == "")
         {
            return true;
         }
         return false;
      }
      
      public function validateWhiteSpace() : Boolean
      {
         if(tf.text.indexOf(" ") != -1)
         {
            return true;
         }
         return false;
      }
   }
}

