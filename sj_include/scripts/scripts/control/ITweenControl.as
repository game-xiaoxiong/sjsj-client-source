package control
{
   import animation.ITween;
   
   public interface ITweenControl
   {
      
      function init() : void;
      
      function stop() : void;
      
      function resume() : void;
      
      function slowDown() : void;
      
      function slowDownAs(param1:int, param2:int, param3:int) : void;
      
      function normalSpeed() : void;
      
      function speedUp() : void;
      
      function addTween(param1:ITween) : void;
      
      function addTweenBefore(param1:ITween) : void;
      
      function set movePlayerTween(param1:ITween) : void;
      
      function removeTween(param1:ITween) : void;
      
      function refresh(param1:int) : void;
   }
}

