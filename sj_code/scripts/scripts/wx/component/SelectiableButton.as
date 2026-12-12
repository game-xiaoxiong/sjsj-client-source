package wx.component
{
   import flash.events.MouseEvent;
   
   public class SelectiableButton extends GraphicButton
   {
      
      public function SelectiableButton()
      {
         super();
         addEventListener(MouseEvent.CLICK,this.graphicBtn_clickHandler);
      }
      
      private function graphicBtn_clickHandler(param1:MouseEvent) : void
      {
         selected = !selected;
      }
   }
}

