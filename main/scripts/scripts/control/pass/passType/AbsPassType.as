package control.pass.passType
{
   import cfg.Global;
   import control.DelayManage;
   import data.passData.PassData;
   import event.GameEvent;
   import net.protocol.map.Send;
   
   public class AbsPassType implements IPassType
   {
      
      protected var m_specialEventArr:Array;
      
      protected var m_cachePassData:PassData;
      
      public function AbsPassType(param1:PassData)
      {
         super();
         m_specialEventArr = [];
         this.m_cachePassData = param1;
         initType();
      }
      
      protected function addSpecialEventListener(param1:int, param2:Function) : void
      {
         if(!m_specialEventArr[param1])
         {
            m_specialEventArr[param1] = param2;
            return;
         }
         throw new Error("重复监听事件");
      }
      
      public function initType() : void
      {
      }
      
      public function actSpecialEvent(param1:int, param2:Array) : void
      {
         if(m_specialEventArr[param1])
         {
            m_specialEventArr[param1](param2);
         }
      }
      
      public function destroy() : void
      {
         m_specialEventArr = [];
         m_cachePassData = null;
      }
      
      protected function leavePass() : void
      {
         Global.g_LocalEvents.dispatchEvent(new GameEvent("GUIDE_EXIT_PASS"));
         Global.g_NetEvents.dispatchEvent(new GameEvent("gameLeaveInstance"));
         Send.leaveInstance();
      }
      
      protected function delayLeavePass() : void
      {
         DelayManage.getInstance().doDelay(4000,leavePass);
      }
   }
}

