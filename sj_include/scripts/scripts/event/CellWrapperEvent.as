package event
{
   import flash.events.Event;
   
   public final class CellWrapperEvent extends Event
   {
      
      public static const BITMAPDATA_LOAD_COMPLETE:String = "bitmapDataLoadComplete";
      
      public function CellWrapperEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

