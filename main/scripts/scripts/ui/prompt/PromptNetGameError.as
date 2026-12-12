package ui.prompt
{
   import flash.events.TextEvent;
   
   public class PromptNetGameError extends PromptMsgBoxImp
   {
      
      public function PromptNetGameError(param1:ErrorData)
      {
         super(param1);
      }
      
      override public function onYes(param1:Object = null) : void
      {
         this.onOk(null);
      }
      
      override public function onNo() : void
      {
         this.onOk(null);
      }
      
      override public function onCancel() : void
      {
         this.onOk(null);
      }
      
      override public function onClose() : void
      {
         this.onOk(null);
      }
      
      override public function linkHandler(param1:TextEvent) : void
      {
         this.onOk(null);
      }
   }
}

