package uiComponent.text
{
   import cfg.Global;
   import flash.events.Event;
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   import flash.ui.Keyboard;
   
   public class F_limitNumberInput extends F_textInput
   {
      
      private var m_limitMaxNum:int = 0;
      
      public function F_limitNumberInput(param1:TextField)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         m_text.restrict = "0-9";
         m_text.addEventListener(Event.CHANGE,this.onTextChangeHandler);
      }
      
      override protected function onStopBubbleHandler(param1:KeyboardEvent) : void
      {
         if(param1.keyCode != Keyboard.ESCAPE)
         {
            param1.stopPropagation();
            Global.g_Stage.focus = m_text;
         }
      }
      
      private function onTextChangeHandler(param1:Event) : void
      {
         var _loc2_:String = m_text.text;
         if(_loc2_.charAt(0) == "0" && _loc2_.length > 1)
         {
            _loc2_ = _loc2_.substr(1);
            m_text.text = _loc2_;
         }
         var _loc3_:int = int(m_text.text);
         if(_loc3_ > this.m_limitMaxNum)
         {
            m_text.text = this.m_limitMaxNum + "";
         }
         dispatchEvent(new Event(Event.CHANGE));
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
         m_text.text = param1;
         this.onTextChangeHandler(null);
      }
   }
}

