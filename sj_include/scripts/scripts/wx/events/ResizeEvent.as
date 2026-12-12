package wx.events
{
   import flash.events.Event;
   
   public class ResizeEvent extends Event
   {
      
      public static const RESIZE:String = "resize";
      
      public var oldHeight:Number;
      
      public var oldWidth:Number;
      
      public function ResizeEvent(param1:String, param2:Boolean = false, param3:Boolean = false, param4:Number = NaN, param5:Number = NaN)
      {
         super(param1,param2,param3);
         this.oldWidth = param4;
         this.oldHeight = param5;
      }
      
      override public function clone() : Event
      {
         return new ResizeEvent(type,bubbles,cancelable,this.oldWidth,this.oldHeight);
      }
   }
}

