package control.buff.server
{
   import cfg.Global;
   import control.buff.AbsBuff;
   import control.buff.IBuff;
   import control.player.me.SkillMeActControl;
   import data.BuffData;
   import data.GameData;
   import data.skill.SkillData;
   import event.LocalEvent;
   import ui.shortcut.ShortcutControl;
   
   public class BuffReleaseExtraSkill extends AbsBuff implements IBuff
   {
      
      public function BuffReleaseExtraSkill(param1:BuffData)
      {
         trace("初始化释放F技能Buff-吕布专属");
         super(param1);
         init();
      }
      
      private function init() : void
      {
         var _loc1_:SkillData = null;
         m_blockCastSkill = true;
         setEffectAction();
         if(GameData.me.id == this.m_data.effectRoleID)
         {
            if(m_data.values && m_data.values.length > 0)
            {
               SkillMeActControl.getInstance().buffReleaseTempSkill = true;
               ShortcutControl.getInstance().getShortcutView().showTempSkillGrid(true);
               _loc1_ = GameData.g_skillAll.getSkill(int(m_data.values[0]));
               GameData.g_tempSkillList.addSkill(_loc1_.id,_loc1_);
               ShortcutControl.getInstance().getShortcutView().updateTempSkillIcon(_loc1_);
            }
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("BUFF_RELEASE_EXTRA_SKILL",true));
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
         m_blockCastSkill = false;
         if(GameData.me.id == this.m_data.effectRoleID)
         {
            GameData.g_tempSkillList.clearSkill();
            SkillMeActControl.getInstance().buffReleaseTempSkill = false;
            ShortcutControl.getInstance().getShortcutView().showTempSkillGrid(false);
            ShortcutControl.getInstance().getShortcutView().updateTempSkillIcon(null);
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("BUFF_RELEASE_EXTRA_SKILL",false));
         }
         super.destroy();
      }
      
      override public function resetBuffAlpha() : Number
      {
         return 0.6;
      }
   }
}

