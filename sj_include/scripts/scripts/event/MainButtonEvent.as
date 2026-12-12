package event
{
   import flash.events.MouseEvent;
   
   public class MainButtonEvent extends MouseEvent
   {
      
      public static const OPEN_DRAGON_PAPER:String = "openDragonPaper";
      
      public function MainButtonEvent(param1:String)
      {
         super(param1);
      }
   }
}

