package control.events
{
   import flash.events.Event;
   
   public final class MapEvent extends Event
   {
      
      public static var MAP_SWITCHID_CHANGE:String = "mapSwitch";
      
      public var mapID:int;
      
      public function MapEvent(param1:String, param2:int)
      {
         super(param1);
         mapID = param2;
      }
   }
}

