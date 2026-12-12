package ui.commonComponent
{
   import flash.events.Event;
   
   public class TabPageClickEvent extends Event
   {
      
      public static const CLICK:String = "CLICK";
      
      private var m_fromIndex:int;
      
      public function TabPageClickEvent(param1:String, param2:int, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         m_fromIndex = param2;
      }
      
      public function get fromIndex() : int
      {
         return m_fromIndex;
      }
   }
}

