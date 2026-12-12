package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class ExtendBackPack extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function ExtendBackPack()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_ExtendBackPack_LevelUp_Mc"] = getDefinitionByName("Fla_ExtendBackPack_LevelUp_Mc") as Class;
         this.resourceDic["Fla_ExtendBackPack_AddTime_Mc"] = getDefinitionByName("Fla_ExtendBackPack_AddTime_Mc") as Class;
         this.resourceDic["Fla_ExtendFashionBackPack_LevelUp_Mc"] = getDefinitionByName("Fla_ExtendFashionBackPack_LevelUp_Mc") as Class;
         this.resourceDic["Fla_ExtendFashionBackPack_AddTime_Mc"] = getDefinitionByName("Fla_ExtendFashionBackPack_AddTime_Mc") as Class;
      }
   }
}

