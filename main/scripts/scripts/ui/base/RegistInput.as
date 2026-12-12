package ui.base
{
   import flash.events.KeyboardEvent;
   
   public class RegistInput extends XyTextInput
   {
      
      public function RegistInput()
      {
         super();
         tf.addEventListener("keyDown",this.onStopBubbleHandler);
      }
      
      private function onStopBubbleHandler(param1:KeyboardEvent) : void
      {
         if(param1.keyCode != 27 && param1.keyCode != 13)
         {
            param1.stopPropagation();
         }
      }
   }
}

