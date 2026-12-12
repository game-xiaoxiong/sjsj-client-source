package control.buff.client
{
   import cfg.constBuffByHandCFG;
   import control.buff.AbsBuff;
   import control.buff.IClientBuff;
   import control.player.ActionControl;
   import data.BuffData;
   import data.RoleData;
   
   public final class BuffLimitAllAction extends AbsBuff implements IClientBuff
   {
      
      public function BuffLimitAllAction(param1:RoleData)
      {
         super(null);
         m_roleData = param1;
         this.init();
      }
      
      private function init() : void
      {
         m_blockKeyMove = true;
         m_blockJump = true;
         m_blockCastSkill = true;
         m_blockKeyInput = false;
         if(m_roleData.h != 0)
         {
            ActionControl.getInstance().startJumpDown(m_roleData);
         }
      }
      
      public function setBlockCastSkill(param1:Boolean) : void
      {
         m_blockCastSkill = param1;
      }
      
      override public function blockKeyDown(param1:int) : Boolean
      {
         if(param1 == 13)
         {
            return false;
         }
         return m_blockKeyInput;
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
         return constBuffByHandCFG.BUFF_LIMIT_ALL_ACTION;
      }
      
      override public function disperse() : void
      {
      }
      
      override public function destroy() : void
      {
         m_blockKeyMove = false;
         m_blockJump = false;
         m_blockCastSkill = false;
         ActionControl.getInstance().renewPlayerDirPanelDirActId(m_roleData);
      }
   }
}

