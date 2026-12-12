package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import data.BuffData;
   import render.role.Player;
   
   public class BuffChangeHeight extends AbsBuff implements IBuff
   {
      
      public function BuffChangeHeight(param1:BuffData)
      {
         trace("改变高度Buff");
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setStroke();
         setEffectAction();
         if(m_data && this.m_roleData)
         {
            this.m_roleData.h = this.m_data.values[0];
            this.m_roleData.isChangeHeight = true;
         }
      }
      
      private function setRoleAlpha(param1:Number) : void
      {
         if(m_displayRole && m_roleData)
         {
            (m_displayRole as Player).alpha = param1;
         }
      }
      
      override public function refresh(param1:int) : void
      {
         super.refresh(param1);
         if(!m_displayRole || !m_roleData)
         {
            return;
         }
      }
      
      override public function destroy() : void
      {
         if(m_data && this.m_roleData)
         {
            this.m_roleData.isChangeHeight = false;
            this.m_roleData.h = 0;
         }
         super.destroy();
      }
      
      override public function resetBuffAlpha() : Number
      {
         return 0;
      }
   }
}

