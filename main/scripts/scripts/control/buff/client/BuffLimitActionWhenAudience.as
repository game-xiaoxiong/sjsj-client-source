package control.buff.client
{
   import cfg.constBuffByHandCFG;
   import control.buff.AbsBuff;
   import control.buff.IClientBuff;
   import data.IroleData;
   
   public class BuffLimitActionWhenAudience extends AbsBuff implements IClientBuff
   {
      
      public function BuffLimitActionWhenAudience(param1:IroleData)
      {
         super(null);
         m_roleData = param1;
         this.init();
      }
      
      private function init() : void
      {
         m_blockCastSkill = true;
         m_blockClickAutoWalk = true;
         m_blockJump = true;
         m_blockKeyMove = true;
         m_blockAction = true;
         if(this.m_roleData.actID == 3 || this.m_roleData.actID == 2 || m_roleData.actID == 37 || m_roleData.actID == 34 || m_roleData.actID == 32)
         {
            this.m_roleData.actID = 1;
         }
      }
      
      override public function refresh(param1:int) : void
      {
      }
      
      override public function get id() : Object
      {
         return constBuffByHandCFG.BUFF_LIMIT_ACTION_WHEN_AUDIENCE;
      }
      
      override public function destroy() : void
      {
         m_roleData = null;
      }
   }
}

