package control.buff.server
{
   import data.BuffData;
   import flash.display.DisplayObject;
   import flash.filters.GlowFilter;
   
   public class BuffNotreduceHP extends BuffInvincible
   {
      
      public function BuffNotreduceHP(param1:BuffData)
      {
         super(param1);
      }
      
      override protected function init() : void
      {
         m_blockHurtAct = false;
         m_current = 0;
         m_index = 0;
         m_role = m_displayRole as DisplayObject;
         if(m_role)
         {
            m_role.filters = [new GlowFilter(16711935,1,3,3,10)];
         }
      }
   }
}

