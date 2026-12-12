package control.vibrate
{
   import animation.ITween;
   import flash.events.EventDispatcher;
   
   public class AbsVibrate extends EventDispatcher implements ITween
   {
      
      protected var m_currTime:int = 0;
      
      protected var m_dest:*;
      
      protected var m_currPosID:int = 0;
      
      protected var m_currXAdd:int = 0;
      
      protected var m_currYAdd:int = 0;
      
      protected var m_currScale:Number = 0;
      
      public var ownerID:int = 0;
      
      public var delay:int = 0;
      
      public var lifeTime:int = 0;
      
      public var xMove:int = 0;
      
      public var yMove:int = 0;
      
      public var scales:Number = 1;
      
      public var interval:int = 0;
      
      public var time:int = 0;
      
      public function AbsVibrate(param1:*)
      {
         super();
         m_currTime = 0;
         m_dest = param1;
      }
      
      public function get dest() : *
      {
         return m_dest;
      }
      
      public function get complete() : Boolean
      {
         throw new Error("此方法需要重写");
      }
      
      public function refresh(param1:int) : void
      {
         throw new Error("此方法需要重写");
      }
      
      public function destroy() : void
      {
         throw new Error("此方法需要重写");
      }
   }
}

