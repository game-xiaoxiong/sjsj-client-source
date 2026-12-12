package control.buff.client
{
   import cfg.constBuffByHandCFG;
   import control.buff.AbsBuff;
   import control.buff.IClientBuff;
   import control.player.ActionControl;
   import data.BuffData;
   import data.RoleData;
   import ui.log.LogManager;
   
   public class BuffLimitMoveJump extends AbsBuff implements IClientBuff
   {
      
      public function BuffLimitMoveJump(param1:RoleData)
      {
         super(null);
         m_roleData = param1;
         if(!m_roleData)
         {
            LogManager.logTrace("BuffLimitMoveJump m_roleData is null~~~~~!");
            return;
         }
         init();
      }
      
      private function init() : void
      {
         m_blockKeyMove = true;
         m_blockJump = true;
         m_blockAction = true;
         m_blockCastSkill = true;
         m_roleData.dir = 0;
         if(m_roleData.actID == 3 || m_roleData.actID == 2 || m_roleData.actID == 32 || m_roleData.actID == 5 || m_roleData.actID == 35 || m_roleData.actID == 37 || m_roleData.actID == 34)
         {
            m_roleData.actID = 1;
         }
      }
      
      override public function get data() : BuffData
      {
         return m_data;
      }
      
      override public function refresh(param1:int) : void
      {
      }
      
      override public function get id() : Object
      {
         return constBuffByHandCFG.BUFF_LIMETE_MOVE_JUMP;
      }
      
      override public function disperse() : void
      {
      }
      
      override public function destroy() : void
      {
         m_blockKeyMove = false;
         m_blockJump = false;
         ActionControl.getInstance().renewPlayerDirPanelDirActId(m_roleData);
      }
   }
}

