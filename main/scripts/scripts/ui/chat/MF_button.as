package ui.chat
{
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   
   public class MF_button extends F_button
   {
      
      public var tabSelected:Boolean;
      
      public function MF_button(param1:SimpleButton)
      {
         super(param1);
         param1.addEventListener("click",graphicBtn_clickHandler);
      }
      
      private function graphicBtn_clickHandler(param1:MouseEvent) : void
      {
         tabSelected = true;
      }
   }
}

