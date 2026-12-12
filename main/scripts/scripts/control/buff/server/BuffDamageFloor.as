package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import data.BuffData;
   
   public class BuffDamageFloor extends AbsBuff implements IBuff
   {
      
      public function BuffDamageFloor(param1:BuffData)
      {
         super(param1);
      }
      
      override public function refresh(param1:int) : void
      {
         super.refresh(param1);
         if(m_roleData && m_roleData.actID != 13)
         {
            m_roleData.actID = 12;
         }
      }
      
      override public function destroy() : void
      {
         super.destroy();
      }
   }
}

