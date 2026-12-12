package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class ThousandTower extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function ThousandTower()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["FlaClassThousandTower"] = getDefinitionByName("FlaClassThousandTower") as Class;
         this.resourceDic["FlaClassThousandTowerRank"] = getDefinitionByName("FlaClassThousandTowerRank") as Class;
         this.resourceDic["FlaClassSoulType"] = getDefinitionByName("FlaClassSoulType") as Class;
         this.resourceDic["FlaClassSoulBattleFlag"] = getDefinitionByName("FlaClassSoulBattleFlag") as Class;
      }
   }
}

