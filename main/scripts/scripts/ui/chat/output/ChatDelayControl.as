package ui.chat.output
{
   import animation.ITween;
   import control.TweenControl;
   import control.ui.ChatControl;
   import data.DataChatMsg;
   import flash.events.Event;
   
   public final class ChatDelayControl implements ITween
   {
      
      private static var m_instnce:ChatDelayControl;
      
      private var m_msgData:DataChatMsg;
      
      private var m_delayList:Array;
      
      private var m_delayTime:int;
      
      private var m_lock:Boolean;
      
      public function ChatDelayControl()
      {
         super();
         this.init();
      }
      
      public static function getInstance() : ChatDelayControl
      {
         if(!m_instnce)
         {
            m_instnce = new ChatDelayControl();
         }
         return m_instnce;
      }
      
      private function init() : void
      {
         this.m_delayList = [];
         this.m_lock = true;
         TweenControl.getInstance().addTween(this);
      }
      
      public function addDelayMsg(param1:DataChatMsg) : void
      {
         this.m_delayList.push(param1);
         this.m_lock = false;
      }
      
      public function refresh(param1:int) : void
      {
         if(this.m_lock)
         {
            return;
         }
         this.m_delayTime++;
         if(this.m_delayTime > 1)
         {
            this.m_delayTime = 0;
            this.m_msgData = this.m_delayList.shift() as DataChatMsg;
            if(this.m_msgData)
            {
               ChatControl.getInstance().addChatMsg(this.m_msgData);
            }
            else
            {
               this.m_lock = true;
            }
         }
      }
      
      public function destroy() : void
      {
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function addEventListener(param1:String, param2:Function, param3:Boolean = false, param4:int = 0, param5:Boolean = false) : void
      {
      }
      
      public function removeEventListener(param1:String, param2:Function, param3:Boolean = false) : void
      {
      }
      
      public function dispatchEvent(param1:Event) : Boolean
      {
         return false;
      }
      
      public function hasEventListener(param1:String) : Boolean
      {
         return false;
      }
      
      public function willTrigger(param1:String) : Boolean
      {
         return false;
      }
   }
}

