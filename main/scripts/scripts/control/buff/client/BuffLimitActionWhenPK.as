package control.buff.client
{
   import cfg.constBuffByHandCFG;
   import control.MessageControl;
   import control.buff.AbsBuff;
   import control.buff.IClientBuff;
   import data.IroleData;
   
   public class BuffLimitActionWhenPK extends AbsBuff implements IClientBuff
   {
      
      public function BuffLimitActionWhenPK(param1:IroleData)
      {
         super(null);
         m_roleData = param1;
         this.init();
      }
      
      private function init() : void
      {
         m_blockCastSkill = true;
         m_blockKeyUp = true;
         m_blockKeyInput = true;
         m_blockClickAutoWalk = true;
         m_blockJump = true;
         m_blockKeyMove = true;
         m_blockAction = true;
         if(this.m_roleData.actID == 3 || this.m_roleData.actID == 2 || m_roleData.actID == 37 || m_roleData.actID == 34 || this.m_roleData.actID == 32)
         {
            this.m_roleData.actID = 1;
         }
         MessageControl.getInstance().sendMeMoveCMD();
      }
      
      override public function refresh(param1:int) : void
      {
      }
      
      override public function get id() : Object
      {
         return constBuffByHandCFG.BUFF_LIMIT_ACTION_WHEN_PK;
      }
      
      override public function destroy() : void
      {
         m_roleData = null;
      }
   }
}

