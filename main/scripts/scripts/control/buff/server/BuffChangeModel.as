package control.buff.server
{
   import control.buff.AbsBuff;
   import data.BuffData;
   
   public class BuffChangeModel extends AbsBuff
   {
      
      public function BuffChangeModel(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setColor();
         setEffectAction();
         setStroke();
         effectSelf();
      }
      
      private function effectSelf() : void
      {
         if(m_data.values[0] != null)
         {
            if(m_data.values[0] != 0)
            {
               m_roleData.buffSoulId = m_data.values[0];
            }
            if(m_data.values[1] != null)
            {
               m_roleData.buffSuitId = m_data.values[1];
            }
            else
            {
               m_roleData.buffSuitId = 1;
            }
         }
      }
      
      override public function destroy() : void
      {
         m_roleData.buffSoulId = 0;
         m_roleData.buffSuitId = 0;
         super.destroy();
      }
   }
}

