package event
{
   import flash.events.Event;
   
   public class EnterAreaEvent extends Event
   {
      
      public static const ENTER_AREA:String = "enter_area";
      
      public var mapID:int = 0;
      
      public function EnterAreaEvent(param1:String, param2:int = 0)
      {
         this.mapID = param2;
         super(param1,false,false);
      }
   }
}

