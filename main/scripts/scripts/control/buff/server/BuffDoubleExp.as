package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import data.BuffData;
   import data.GameData;
   
   public class BuffDoubleExp extends AbsBuff implements IBuff
   {
      
      public function BuffDoubleExp(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         m_data.time = m_data.effectValue * 60 * 1000;
      }
      
      override public function resetBuffEffects() : void
      {
         m_roleData = null;
         m_roleData = GameData.g_playerList.getPlayer(m_data.effectRoleID);
      }
      
      override public function refresh(param1:int) : void
      {
         if(m_data)
         {
            m_data.time -= param1;
            if(m_data.time <= 0)
            {
               if(m_roleData && m_roleData.buffContainer)
               {
                  m_roleData.buffContainer.removeBuff(m_data.id);
               }
               destroySelf();
            }
         }
      }
      
      private function destroySelf() : void
      {
         super.destroy();
      }
      
      override protected function setEffectAction() : void
      {
      }
      
      override public function destroy() : void
      {
      }
   }
}

