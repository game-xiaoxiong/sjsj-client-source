package ui.room
{
   import event.ParameterEvent;
   
   public class RoomEvent extends ParameterEvent
   {
      
      public static const CLICK_ROOM:String = "CLICK_ROOM";
      
      public function RoomEvent(param1:String, param2:* = null, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param2,param3,param4);
      }
   }
}

