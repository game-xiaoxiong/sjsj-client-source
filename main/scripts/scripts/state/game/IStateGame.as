package state.game
{
   import state.IState;
   
   public interface IStateGame extends IState
   {
      
      function get type() : int;
      
      function onKeyDown(param1:int) : void;
      
      function onKeyUp(param1:int) : void;
      
      function onStageFocusActive() : void;
      
      function onStageFoucsInActive() : void;
      
      function reset() : void;
      
      function currentSubState() : IStateGame;
   }
}

