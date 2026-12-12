package state.game
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public class AbsStateGame extends EventDispatcher implements IStateGame
   {
      
      protected var m_type:int = -1;
      
      protected var m_isInitOnced:Boolean;
      
      public function AbsStateGame()
      {
         super();
         init();
      }
      
      protected function init() : void
      {
      }
      
      protected function initOnceWhenEnter() : void
      {
      }
      
      public function onKeyDown(param1:int) : void
      {
      }
      
      public function onKeyUp(param1:int) : void
      {
      }
      
      public function onStageFocusActive() : void
      {
      }
      
      public function onStageFoucsInActive() : void
      {
      }
      
      public function currentSubState() : IStateGame
      {
         return null;
      }
      
      public function enter() : void
      {
         if(m_isInitOnced == false)
         {
            initOnceWhenEnter();
            m_isInitOnced = true;
         }
      }
      
      public function reset() : void
      {
         this.m_isInitOnced = false;
      }
      
      public function exit() : void
      {
         dispatchEvent(new Event("complete"));
      }
      
      public function get type() : int
      {
         return m_type;
      }
   }
}

