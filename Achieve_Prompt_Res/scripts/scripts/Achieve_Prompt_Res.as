package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class Achieve_Prompt_Res extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function Achieve_Prompt_Res()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_achProm4"] = getDefinitionByName("SJ_achProm4") as Class;
         this.resourceDic["SJ_achProm3"] = getDefinitionByName("SJ_achProm3") as Class;
         this.resourceDic["SJ_achProm2"] = getDefinitionByName("SJ_achProm2") as Class;
         this.resourceDic["SJ_achProm1"] = getDefinitionByName("SJ_achProm1") as Class;
         this.resourceDic["SJ_achProm5"] = getDefinitionByName("SJ_achProm5") as Class;
         this.resourceDic["SJ_achProm6"] = getDefinitionByName("SJ_achProm6") as Class;
         this.resourceDic["SJ_achProm7"] = getDefinitionByName("SJ_achProm7") as Class;
         this.resourceDic["SJ_achProm8"] = getDefinitionByName("SJ_achProm8") as Class;
         this.resourceDic["SJ_achProm9"] = getDefinitionByName("SJ_achProm9") as Class;
         this.resourceDic["SJ_achProm10"] = getDefinitionByName("SJ_achProm10") as Class;
      }
   }
}

