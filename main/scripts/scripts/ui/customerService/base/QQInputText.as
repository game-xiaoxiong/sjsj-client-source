package ui.customerService.base
{
   import flash.events.KeyboardEvent;
   import flash.text.TextField;
   import uiComponent.text.F_textInput;
   
   public class QQInputText extends F_textInput
   {
      
      public function QQInputText(param1:TextField)
      {
         super(param1);
      }
      
      override protected function onStopBubbleHandler(param1:KeyboardEvent) : void
      {
         param1.stopPropagation();
      }
   }
}

