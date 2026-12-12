package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import control.map.MapControl;
   import data.BuffData;
   import data.GameData;
   
   public class BuffAddMask extends AbsBuff implements IBuff
   {
      
      public function BuffAddMask(param1:BuffData)
      {
         trace("添加场景Mask");
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setStroke();
         setEffectAction();
         if(m_data && this.m_roleData && GameData.me && this.m_roleData.id == GameData.me.id)
         {
            MapControl.getInstance().showPassMask(true);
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
            MapControl.getInstance().showPassMask(false);
         }
         super.destroy();
      }
   }
}

