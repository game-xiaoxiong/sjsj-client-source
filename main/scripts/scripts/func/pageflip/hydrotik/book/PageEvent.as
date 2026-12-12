package func.pageflip.hydrotik.book
{
   import flash.events.Event;
   
   public class PageEvent extends Event
   {
      
      public static const FLIP_START:String = "flipStart";
      
      public static const FLIP_COMPLETE:String = "flipComplete";
      
      public var targ:*;
      
      public var page:Page;
      
      public function PageEvent(param1:String, param2:*, param3:Page, param4:Boolean = false, param5:Boolean = false)
      {
         super(param1,param4,param5);
         targ = param2;
         page = param3;
      }
   }
}

