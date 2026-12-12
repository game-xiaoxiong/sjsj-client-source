package control.buff.server
{
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import control.events.DataRoleEvent;
   import data.BuffData;
   import data.GameData;
   import data.IroleData;
   
   public class BuffElement extends AbsBuff implements IBuff
   {
      
      public function BuffElement(param1:IroleData)
      {
         m_data = new BuffData();
         m_data.time = -1000;
         m_data.layout = 1;
         m_roleData = param1;
         m_data.effectRoleID = m_roleData.id;
         m_data.effectact = 0;
         super(m_data);
         init();
      }
      
      private function init() : void
      {
         if(m_roleData.id != GameData.g_id)
         {
            trace("给其他人加上魂解Buff");
         }
         m_data.effectact = m_roleData.elementBuffEffect;
         m_roleData.addEventListener(DataRoleEvent.CHANGE_REMOVE_ELEMENT,onRemoveElementEffect);
         m_roleData.addEventListener(DataRoleEvent.CHANGE_ADD_ELEMENT,onAddElementEffect);
         setEffectAction();
      }
      
      private function onRemoveElementEffect(param1:DataRoleEvent) : void
      {
         m_data.effectact = 0;
         if(m_displayRole)
         {
            m_displayRole.removeEffect(m_data.id);
         }
      }
      
      private function onAddElementEffect(param1:DataRoleEvent) : void
      {
         m_data.effectact = m_roleData.elementBuffEffect;
         setEffectAction();
      }
      
      override public function destroy() : void
      {
         if(m_roleData)
         {
            m_roleData.removeEventListener(DataRoleEvent.CHANGE_REMOVE_ELEMENT,onRemoveElementEffect);
            m_roleData.removeEventListener(DataRoleEvent.CHANGE_ADD_ELEMENT,onAddElementEffect);
         }
         super.destroy();
      }
   }
}

