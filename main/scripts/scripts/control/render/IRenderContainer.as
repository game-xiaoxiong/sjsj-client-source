package control.render
{
   import animation.ITween;
   
   public interface IRenderContainer extends ITween
   {
      
      function addTween(param1:ITween) : void;
      
      function removeTween(param1:ITween) : void;
      
      function changeSpeed(param1:Number) : void;
      
      function get curSpeed() : Number;
   }
}

