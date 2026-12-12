package control.render
{
   import animation.ITween;
   import data.IroleData;
   
   public interface IRenderContainerControl
   {
      
      function addTween(param1:ITween, param2:int) : Boolean;
      
      function removeTween(param1:ITween) : Boolean;
      
      function refreshTween(param1:int, param2:int) : void;
      
      function changeAllSpeed(param1:Number) : void;
      
      function changeOneSpeed(param1:IroleData, param2:Number) : void;
   }
}

