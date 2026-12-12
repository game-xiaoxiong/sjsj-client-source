package wx.events
{
   import flash.events.Event;
   
   public class ScrollEvent extends Event
   {
      
      public static const SCROLL:String = "scroll";
      
      public var direction:String;
      
      public var position:Number;
      
      public function ScrollEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
      
      override public function clone() : Event
      {
         var _loc1_:ScrollEvent = new ScrollEvent(type,bubbles,cancelable);
         _loc1_.direction = this.direction;
         _loc1_.position = this.position;
         return _loc1_;
      }
   }
}

