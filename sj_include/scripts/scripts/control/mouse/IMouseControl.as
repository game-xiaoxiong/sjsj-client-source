package control.mouse
{
   public interface IMouseControl
   {
      
      function switchState(param1:IStateMouse) : void;
      
      function onMouseDown(param1:IMInteractive) : void;
      
      function onMouseMove(param1:IMInteractive) : void;
      
      function onClick(param1:IMInteractive) : void;
      
      function onMouseUp(param1:IMInteractive) : void;
      
      function onMouseDoubleClick(param1:IMInteractive) : void;
      
      function isMouseDragingSomeThing() : Boolean;
      
      function getCurrentDragThing() : IMInteractive;
      
      function forceToClearDragingThing() : void;
      
      function backToNormalDrag() : void;
   }
}

