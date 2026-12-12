package func.zhenZhangLiao.bowForge
{
   import flash.events.Event;
   
   public class BowForgeEvent extends Event
   {
      
      public static const HIT:String = "bowForgeHit";
      
      public static const HAMMER_COMPLETE:String = "bowForgeHammerComplete";
      
      public var markerX:Number;
      
      public var targetX:Number;
      
      public var hit:Boolean;
      
      public function BowForgeEvent(param1:String, param2:Number, param3:Number, param4:Boolean = true)
      {
         super(param1,true,false);
         this.markerX = param2;
         this.targetX = param3;
         this.hit = param4;
      }
      
      override public function clone() : Event
      {
         return new BowForgeEvent(type,markerX,targetX,hit);
      }
   }
}

