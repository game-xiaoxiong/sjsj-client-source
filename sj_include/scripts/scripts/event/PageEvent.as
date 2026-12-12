package event
{
   import flash.events.Event;
   
   public class PageEvent extends Event
   {
      
      public static const PAGE_UP:String = "PAGE_UP";
      
      public static const PAGE_DOWN:String = "PAGE_DOWN";
      
      public static const PAGE_CHANGE:String = "PAGE_CHANGE";
      
      public function PageEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
   }
}

