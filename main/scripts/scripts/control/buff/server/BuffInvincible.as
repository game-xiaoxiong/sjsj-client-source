package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import data.BuffData;
   import flash.display.DisplayObject;
   import flash.filters.GlowFilter;
   
   public class BuffInvincible extends AbsBuff implements IBuff
   {
      
      protected var m_role:DisplayObject;
      
      protected var m_current:int;
      
      protected var m_index:int;
      
      protected var m_filterArr:Array;
      
      public function BuffInvincible(param1:BuffData)
      {
         super(param1);
         init();
      }
      
      protected function init() : void
      {
         m_blockHurtAct = true;
         m_current = 0;
         m_index = 0;
         m_role = m_displayRole as DisplayObject;
         if(m_role && m_data.id != 7011)
         {
            m_role.filters = [new GlowFilter(16711680,1,3,3,10)];
         }
         setStroke();
      }
      
      override public function destroy() : void
      {
         super.destroy();
         if(m_role)
         {
            m_role.filters = [];
         }
      }
   }
}

