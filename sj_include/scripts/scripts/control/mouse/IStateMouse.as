package control.mouse
{
   import state.IState;
   
   public interface IStateMouse extends IState
   {
      
      function onMouseDown(param1:IMInteractive) : void;
      
      function onMouseMove(param1:IMInteractive) : void;
      
      function onMouseUp(param1:IMInteractive) : void;
      
      function onMouseClick(param1:IMInteractive) : void;
      
      function onMouseDoubleClick(param1:IMInteractive) : void;
      
      function getDragingTing() : IMInteractive;
      
      function isDragingSomeThing() : Boolean;
   }
}

