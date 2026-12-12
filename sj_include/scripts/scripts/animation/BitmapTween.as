package animation
{
   import flash.display.MovieClip;
   import flash.events.EventDispatcher;
   
   public class BitmapTween extends EventDispatcher implements ITween
   {
      
      public var m_tweenContent:MovieClip;
      
      public function BitmapTween(param1:MovieClip)
      {
         super();
         this.m_tweenContent = param1;
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      public function destroy() : void
      {
      }
   }
}

