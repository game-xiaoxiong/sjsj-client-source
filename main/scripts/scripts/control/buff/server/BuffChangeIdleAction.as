package control.buff.server
{
   import control.MessageControl;
   import control.buff.AbsBuff;
   import control.events.DataRoleEvent;
   import data.BuffData;
   import flash.events.Event;
   
   public class BuffChangeIdleAction extends AbsBuff
   {
      
      public function BuffChangeIdleAction(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         stopRole();
         setStroke();
         setEffectAction();
         setAction();
         m_blockCastSkill = true;
         m_blockJump = true;
         m_blockKeyMove = true;
         MessageControl.getInstance().sendBuffPos(m_roleData);
      }
      
      override public function blockKeyDown(param1:int) : Boolean
      {
         if(param1 == 13)
         {
            return false;
         }
         return m_blockKeyInput;
      }
      
      private function setAction() : void
      {
         if(m_roleData.actID == 1 || m_roleData.actID == 33 || m_roleData.actID == 38 || m_roleData.actID == 50)
         {
            m_roleData.actID = m_data.values[0];
         }
         m_roleData.addEventListener(DataRoleEvent.CHANGE_ACTION,onActChange);
      }
      
      private function onActChange(param1:Event) : void
      {
         if(m_roleData.actID == 1 || m_roleData.actID == 33 || m_roleData.actID == 38 || m_roleData.actID == 50)
         {
            m_roleData.actID = m_data.values[0];
         }
      }
      
      override protected function onComplete() : void
      {
         if(m_roleData.actID == m_data.values[0])
         {
            m_roleData.actID = 1;
         }
      }
      
      override public function destroy() : void
      {
         m_roleData.removeEventListener(DataRoleEvent.CHANGE_ACTION,onActChange);
         m_blockCastSkill = false;
         m_blockJump = false;
         m_blockKeyMove = false;
         super.destroy();
      }
   }
}

