package ui.prompt
{
   import cfg.Global;
   import control.prompt.message.AbsPromptMessage;
   import event.LocalEvent;
   
   public class PromptMsgBoxImp extends AbsPromptMessage
   {
      
      private var m_error:ErrorData;
      
      private var m_text:String;
      
      public function PromptMsgBoxImp(param1:ErrorData)
      {
         super();
         this.m_error = param1;
      }
      
      override public function get type() : int
      {
         return 3;
      }
      
      override public function get content() : String
      {
         return this.m_text;
      }
      
      override public function set content(param1:String) : void
      {
         this.m_text = param1;
      }
      
      override public function onOk(param1:Object = null) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("errorCfgEvent",this.m_error.errorID));
         this.m_error = null;
      }
   }
}

