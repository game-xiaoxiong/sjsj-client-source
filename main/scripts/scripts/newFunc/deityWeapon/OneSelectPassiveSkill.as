package newFunc.deityWeapon
{
   import data.skill.SkillData;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.newSoulSkill.SoulSkillControl;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class OneSelectPassiveSkill
   {
      
      private var m_content:MovieClip;
      
      private var m_id:int;
      
      private var m_status:int;
      
      private var m_btnSkillChange:F_button;
      
      private var m_textSkillName:F_label;
      
      private var m_textSkillLevel:F_label;
      
      private var m_mcSkillIcon:F_absGrid;
      
      private var m_mcSoulIcon:F_absGrid;
      
      private var _soulSlotData:SoulSlotData;
      
      private var m_skillData:SkillData;
      
      public function OneSelectPassiveSkill(param1:MovieClip, param2:int)
      {
         super();
         m_content = param1;
         m_id = param2;
         initName();
      }
      
      private function initName() : void
      {
         m_btnSkillChange = new F_button(m_content["fla_btnSkillChange"] as SimpleButton);
         m_textSkillName = new F_label(m_content["fla_textSkillName"] as TextField);
         m_textSkillLevel = new F_label(m_content["fla_textSkillLevel"] as TextField);
         m_mcSkillIcon = new F_absGrid(this.m_id,m_content["fla_mcSkillIcon"] as MovieClip);
         m_mcSoulIcon = new F_absGrid(this.m_id,m_content["fla_mcSoulIcon"] as MovieClip);
         this.initListener();
      }
      
      private function initListener() : void
      {
         this.m_btnSkillChange.addEventListener("click",onSkillChange);
      }
      
      private function onSkillChange(param1:MouseEvent) : void
      {
         DeityWeaponSend.sendSelectWeaponSkill(this._soulSlotData.slotId,m_skillData.id);
      }
      
      public function resetData(param1:SkillData) : void
      {
         if(!param1)
         {
            m_content.visible = false;
            return;
         }
         _soulSlotData = SoulSkillControl.getInstance().getCurrentSoul();
         m_content.visible = true;
         m_skillData = param1;
         m_textSkillName.text = m_skillData.name;
         m_textSkillLevel.text = "Lv." + m_skillData.level;
         m_mcSkillIcon.addOrUpdateIcon(m_skillData,6,true);
         m_mcSoulIcon.addOrUpdateIcon(_soulSlotData.ball);
      }
   }
}

