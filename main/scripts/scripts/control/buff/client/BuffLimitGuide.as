package control.buff.client
{
   import cfg.constBuffByHandCFG;
   import control.buff.AbsBuff;
   import control.buff.IClientBuff;
   import control.player.ActionControl;
   import data.BuffData;
   import data.RoleData;
   import ui.log.LogManager;
   
   public final class BuffLimitGuide extends AbsBuff implements IClientBuff
   {
      
      public function BuffLimitGuide(param1:RoleData)
      {
         super(null);
         m_roleData = param1;
         if(!m_roleData)
         {
            LogManager.logTrace("BuffLimitGuide m_roleData is null~~~~~!");
            return;
         }
         this.init();
      }
      
      private function init() : void
      {
         m_blockKeyMove = true;
         m_blockKeyInput = true;
         m_blockJump = true;
         m_blockAction = true;
         m_blockCastSkill = true;
         m_blockClickAutoWalk = true;
         if(m_roleData.actID == 3 || m_roleData.actID == 2 || m_roleData.actID == 37 || m_roleData.actID == 34 || m_roleData.actID == 32)
         {
            m_roleData.actID = 1;
         }
      }
      
      override public function get data() : BuffData
      {
         return m_data;
      }
      
      override public function blockKeyDown(param1:int) : Boolean
      {
         if(param1 == 13)
         {
            return false;
         }
         return true;
      }
      
      override public function refresh(param1:int) : void
      {
      }
      
      override public function get id() : Object
      {
         return constBuffByHandCFG.BUFF_LIMIT_GUIDE;
      }
      
      override public function disperse() : void
      {
      }
      
      override public function destroy() : void
      {
         m_blockKeyMove = false;
         m_blockJump = false;
         m_blockAction = false;
         m_blockCastSkill = false;
         m_blockClickAutoWalk = false;
         ActionControl.getInstance().renewPlayerDirPanelDirActId(m_roleData);
      }
   }
}

