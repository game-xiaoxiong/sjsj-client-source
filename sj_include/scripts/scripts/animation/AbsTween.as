package animation
{
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   
   public class AbsTween extends EventDispatcher implements ITween
   {
      
      public function AbsTween(param1:IEventDispatcher = null)
      {
         super(param1);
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

