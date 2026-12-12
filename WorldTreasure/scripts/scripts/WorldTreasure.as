package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="500",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class WorldTreasure extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function WorldTreasure()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["WorldTreasurePanel"] = getDefinitionByName("WorldTreasurePanel") as Class;
         this.resourceDic["WroldTreasureHelp"] = getDefinitionByName("WroldTreasureHelp") as Class;
         this.resourceDic["WorldTreasure_Animation_Search"] = getDefinitionByName("WorldTreasure_Animation_Search") as Class;
      }
   }
}

