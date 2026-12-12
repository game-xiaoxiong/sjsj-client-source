package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#000000",frameRate="24")]
   public class KingdomBuilding extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function KingdomBuilding()
      {
         super();
         this.resourceDic["KingdomBuilding_5"] = getDefinitionByName("KingdomBuilding_5") as Class;
         this.resourceDic["KingdomBuilding_2"] = getDefinitionByName("KingdomBuilding_2") as Class;
         this.resourceDic["KingdomBuilding_4"] = getDefinitionByName("KingdomBuilding_4") as Class;
         this.resourceDic["KingdomBuilding_3"] = getDefinitionByName("KingdomBuilding_3") as Class;
         this.resourceDic["KingdomBuilding_6"] = getDefinitionByName("KingdomBuilding_6") as Class;
         this.resourceDic["KingdomBuilding_9"] = getDefinitionByName("KingdomBuilding_9") as Class;
         this.resourceDic["KingdomBuilding_7"] = getDefinitionByName("KingdomBuilding_7") as Class;
         this.resourceDic["KingdomBuilding_8"] = getDefinitionByName("KingdomBuilding_8") as Class;
         this.resourceDic["KingdomBuilding_10"] = getDefinitionByName("KingdomBuilding_10") as Class;
         this.resourceDic["KingdomBuilding_1"] = getDefinitionByName("KingdomBuilding_1") as Class;
         this.resourceDic["KingdomBuilding_101"] = getDefinitionByName("KingdomBuilding_101") as Class;
      }
   }
}

