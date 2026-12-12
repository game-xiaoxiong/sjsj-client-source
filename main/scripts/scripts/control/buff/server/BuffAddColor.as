package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import control.map.MapControl;
   import data.BuffData;
   import data.GameData;
   
   public class BuffAddColor extends AbsBuff implements IBuff
   {
      
      public function BuffAddColor(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setStroke();
         setEffectAction();
         if(m_data && this.m_roleData && GameData.me && this.m_roleData.id == GameData.me.id)
         {
            MapControl.getInstance().showMapColor(true);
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
         if(m_data && this.m_roleData && GameData.me && this.m_roleData.id == GameData.me.id)
         {
            MapControl.getInstance().showMapColor(false);
         }
         super.destroy();
      }
      
      override public function resetBuffAlpha() : Number
      {
         return 0;
      }
   }
}

