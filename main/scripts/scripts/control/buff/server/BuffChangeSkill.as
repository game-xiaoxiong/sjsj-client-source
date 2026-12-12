package control.buff.server
{
   import cfg.Global;
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import data.BuffData;
   import data.GameData;
   import event.LocalEvent;
   
   public class BuffChangeSkill extends AbsBuff implements IBuff
   {
      
      private var m_param:Object;
      
      public function BuffChangeSkill(param1:BuffData)
      {
         trace("更换技能快捷栏技能");
         super(param1);
         init();
      }
      
      private function init() : void
      {
         setEffectAction();
         m_param = {};
         m_param.buffId = this.m_data.id;
         if(GameData.me.id == this.m_data.effectRoleID)
         {
            m_param.flag = 1;
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("BUFF_CHANGE_SKILL",m_param));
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
         if(GameData.me.id == this.m_data.effectRoleID)
         {
            m_param.flag = 0;
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("BUFF_CHANGE_SKILL",m_param));
         }
         super.destroy();
      }
      
      override public function resetBuffAlpha() : Number
      {
         return 1;
      }
   }
}

