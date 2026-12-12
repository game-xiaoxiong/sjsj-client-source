package animation
{
   public interface ITween
   {
      
      function get complete() : Boolean;
      
      function refresh(param1:int) : void;
      
      function destroy() : void;
   }
}

