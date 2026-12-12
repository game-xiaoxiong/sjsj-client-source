package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class PassiveSkill_RES_ZhangLiang extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function PassiveSkill_RES_ZhangLiang()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_PassiveSkillMain_ZhangLiang"] = getDefinitionByName("SJ_PassiveSkillMain_ZhangLiang") as Class;
         this.resourceDic["SJ_PassiveSkill_UseItem_ZhangLiang"] = getDefinitionByName("SJ_PassiveSkill_UseItem_ZhangLiang") as Class;
      }
   }
}

