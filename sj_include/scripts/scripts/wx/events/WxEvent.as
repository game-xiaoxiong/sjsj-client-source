package wx.events
{
   import flash.events.Event;
   
   public class WxEvent extends Event
   {
      
      public static const INITIALIZE:String = "initialize";
      
      public static const INVALID:String = "invalid";
      
      public static const PREINITIALIZE:String = "preinitialize";
      
      public static const UPDATE_COMPLETE:String = "updateComplete";
      
      public static const CREATION_COMPLETE:String = "creationComplete";
      
      public static const ADD:String = "add";
      
      public static const REMOVE:String = "remove";
      
      public static const SHOW:String = "show";
      
      public static const HIDE:String = "hide";
      
      public static const MOVE:String = "move";
      
      public static const ADDED:String = "added";
      
      public static const REMOVED:String = "removed";
      
      public function WxEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
      
      override public function clone() : Event
      {
         return new WxEvent(type,bubbles,cancelable);
      }
   }
}

