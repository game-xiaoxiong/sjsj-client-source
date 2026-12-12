package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class SoulTreasure extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function SoulTreasure()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SoulTreasure_Lock"] = getDefinitionByName("SoulTreasure_Lock") as Class;
         this.resourceDic["SoulTreasure_Main"] = getDefinitionByName("SoulTreasure_Main") as Class;
         this.resourceDic["SoulTreasure_Report"] = getDefinitionByName("SoulTreasure_Report") as Class;
         this.resourceDic["SJ_Common_Item_Lock"] = getDefinitionByName("SJ_Common_Item_Lock") as Class;
      }
   }
}

