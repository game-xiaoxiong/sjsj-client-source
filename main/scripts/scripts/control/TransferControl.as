package control
{
   import cfg.Global;
   import event.LocalEvent;
   
   public class TransferControl
   {
      
      private static var m_transfer:TransferControl;
      
      public function TransferControl()
      {
         super();
      }
      
      public static function getInstance() : TransferControl
      {
         if(!m_transfer)
         {
            m_transfer = new TransferControl();
         }
         return m_transfer;
      }
      
      public function dispatchUpdateTeamLeaderEvent(param1:int) : void
      {
         var _loc2_:LocalEvent = new LocalEvent("updateTeamLeader",param1);
         Global.g_LocalEvents.dispatchEvent(_loc2_);
      }
      
      public function dispatchUpdateGamePropsEvent(param1:Array) : void
      {
         if(!param1 || param1.length == 0)
         {
            return;
         }
         var _loc2_:LocalEvent = new LocalEvent("updateGameProps",param1);
         Global.g_LocalEvents.dispatchEvent(_loc2_);
      }
      
      public function dispatchUpdateKeyPanelEvent(param1:int) : void
      {
         var _loc2_:LocalEvent = new LocalEvent("updateKeyPanelGrid",param1);
         Global.g_LocalEvents.dispatchEvent(_loc2_);
      }
   }
}

