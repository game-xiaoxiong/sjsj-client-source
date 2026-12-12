package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class OrbmentPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function OrbmentPanel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_SkillHint_Mc"] = getDefinitionByName("Fla_SkillHint_Mc") as Class;
         this.resourceDic["Fla_Synth_Mc"] = getDefinitionByName("Fla_Synth_Mc") as Class;
         this.resourceDic["Fla_LevelUp_Mc"] = getDefinitionByName("Fla_LevelUp_Mc") as Class;
         this.resourceDic["Fla_Inlay_Mc"] = getDefinitionByName("Fla_Inlay_Mc") as Class;
         this.resourceDic["Fla_mcOrbmentInlay"] = getDefinitionByName("Fla_mcOrbmentInlay") as Class;
         this.resourceDic["Fla_Stone_Mc"] = getDefinitionByName("Fla_Stone_Mc") as Class;
         this.resourceDic["Fla_WakeUpHint_Mc"] = getDefinitionByName("Fla_WakeUpHint_Mc") as Class;
         this.resourceDic["Fla_StoneWakeUp_Mc"] = getDefinitionByName("Fla_StoneWakeUp_Mc") as Class;
         this.resourceDic["Fla_ImprintHint_MC"] = getDefinitionByName("Fla_ImprintHint_MC") as Class;
         this.resourceDic["Fla_OrbmentPointList_Mc"] = getDefinitionByName("Fla_OrbmentPointList_Mc") as Class;
      }
   }
}

