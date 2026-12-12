package ui.base
{
   import cfg.Global;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   
   public class LimitNumberInput extends XyTextInput
   {
      
      private var m_limitMaxNum:int = 0;
      
      public function LimitNumberInput()
      {
         super();
         tf.restrict = "0-9";
         tf.addEventListener("keyDown",this.onStopBubbleHandler);
         tf.addEventListener("change",this.onTextChangeHandler);
      }
      
      private function onStopBubbleHandler(param1:KeyboardEvent) : void
      {
         if(param1.keyCode != 27)
         {
            param1.stopPropagation();
            Global.g_Stage.focus = tf;
         }
      }
      
      private function onTextChangeHandler(param1:Event) : void
      {
         var _loc2_:String = tf.text;
         if(_loc2_.length > 1 && _loc2_.charAt(0) == "0")
         {
            _loc2_ = _loc2_.substr(1);
            tf.text = _loc2_;
         }
         var _loc3_:int = int(tf.text);
         if(_loc3_ > this.m_limitMaxNum)
         {
            tf.text = this.m_limitMaxNum + "";
         }
         dispatchEvent(new Event("change"));
      }
      
      public function set limitMaxNum(param1:int) : void
      {
         this.m_limitMaxNum = param1;
      }
      
      public function get limitMaxNum() : int
      {
         return this.m_limitMaxNum;
      }
      
      public function setTextWithDispatch(param1:String) : void
      {
         tf.text = param1;
         tf.dispatchEvent(new Event("change"));
      }
   }
}

