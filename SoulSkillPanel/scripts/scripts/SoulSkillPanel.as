package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class SoulSkillPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulSkillPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_SkillChangePanel_mc"] = getDefinitionByName("Fla_SkillChangePanel_mc") as Class;
         this.resourceDic["Fla_SkillForbidden_List"] = getDefinitionByName("Fla_SkillForbidden_List") as Class;
         this.resourceDic["Fla_ActiveCombo_Skill"] = getDefinitionByName("Fla_ActiveCombo_Skill") as Class;
         this.resourceDic["Fla_ActiveCombo_Alert"] = getDefinitionByName("Fla_ActiveCombo_Alert") as Class;
         this.resourceDic["Fla_NewSoulSkillPanel_mc"] = getDefinitionByName("Fla_NewSoulSkillPanel_mc") as Class;
         this.resourceDic["Fla_NewSoulSkillPanel_mc1"] = getDefinitionByName("Fla_NewSoulSkillPanel_mc1") as Class;
         this.resourceDic["Fla_NewSoulSkillPanel_mc2"] = getDefinitionByName("Fla_NewSoulSkillPanel_mc2") as Class;
         this.resourceDic["Fla_SkillSlotEnhanc_Dict"] = getDefinitionByName("Fla_SkillSlotEnhanc_Dict") as Class;
         this.resourceDic["Fla_SkillSlotEnhanc_XuYuan"] = getDefinitionByName("Fla_SkillSlotEnhanc_XuYuan") as Class;
      }
   }
}

