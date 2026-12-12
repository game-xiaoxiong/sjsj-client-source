package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import data.BuffData;
   import render.role.Player;
   
   public class BuffFullHide extends AbsBuff implements IBuff
   {
      
      public function BuffFullHide(param1:BuffData)
      {
         trace("初始化全隐身无敌Buff");
         super(param1);
         init();
      }
      
      private function init() : void
      {
         m_blockHurtAct = true;
         setStroke();
         setEffectAction();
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
         setRoleAlpha(0);
      }
      
      override public function destroy() : void
      {
         m_blockHurtAct = false;
         setRoleAlpha(1);
         super.destroy();
      }
      
      override public function resetBuffAlpha() : Number
      {
         return 0;
      }
   }
}

