package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class PassiveSkill_RES_SunCe extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function PassiveSkill_RES_SunCe()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_PassiveSkillMain_SunCe"] = getDefinitionByName("SJ_PassiveSkillMain_SunCe") as Class;
         this.resourceDic["SJ_PassiveSkill_UseItem_SunCe"] = getDefinitionByName("SJ_PassiveSkill_UseItem_SunCe") as Class;
      }
   }
}

