package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#0d1a21",frameRate="24")]
   public class KingdomLevel extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function KingdomLevel()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_BuildingLevel_Camp_Mc"] = getDefinitionByName("Fla_BuildingLevel_Camp_Mc") as Class;
         this.resourceDic["Fla_BuildingLevel_Stone_Mc"] = getDefinitionByName("Fla_BuildingLevel_Stone_Mc") as Class;
         this.resourceDic["Fla_BuildingLevel_Storage_Mc"] = getDefinitionByName("Fla_BuildingLevel_Storage_Mc") as Class;
         this.resourceDic["Fla_BuildingLevel_Food_Mc"] = getDefinitionByName("Fla_BuildingLevel_Food_Mc") as Class;
         this.resourceDic["Fla_BuildingLevel_Wall_Mc"] = getDefinitionByName("Fla_BuildingLevel_Wall_Mc") as Class;
         this.resourceDic["KingdomLevel_BuySoldier_Mc"] = getDefinitionByName("KingdomLevel_BuySoldier_Mc") as Class;
         this.resourceDic["Fla_BuildingLevel_Tower_Mc"] = getDefinitionByName("Fla_BuildingLevel_Tower_Mc") as Class;
         this.resourceDic["Fla_Donate_Rank_Mc"] = getDefinitionByName("Fla_Donate_Rank_Mc") as Class;
         this.resourceDic["Fla_BuildingLevel_Magic_Mc"] = getDefinitionByName("Fla_BuildingLevel_Magic_Mc") as Class;
         this.resourceDic["KingdomLevel_SettingWall_Mc"] = getDefinitionByName("KingdomLevel_SettingWall_Mc") as Class;
         this.resourceDic["KingdomLevel_SpeedUp"] = getDefinitionByName("KingdomLevel_SpeedUp") as Class;
         this.resourceDic["Fla_BuildingLevel_Rest_Mc"] = getDefinitionByName("Fla_BuildingLevel_Rest_Mc") as Class;
         this.resourceDic["Fla_ChooseSeed_Mc"] = getDefinitionByName("Fla_ChooseSeed_Mc") as Class;
         this.resourceDic["Fla_BuildingLevel_Home_Mc"] = getDefinitionByName("Fla_BuildingLevel_Home_Mc") as Class;
         this.resourceDic["KingdomLevel_ResDialog"] = getDefinitionByName("KingdomLevel_ResDialog") as Class;
         this.resourceDic["Fla_BuildingLevel_CampBroke_Mc"] = getDefinitionByName("Fla_BuildingLevel_CampBroke_Mc") as Class;
         this.resourceDic["Fla_BlueStone_Png"] = getDefinitionByName("Fla_BlueStone_Png") as Class;
         this.resourceDic["Fla_BlueStone_Harvest_Png"] = getDefinitionByName("Fla_BlueStone_Harvest_Png") as Class;
         this.resourceDic["Fla_Chicken_Png"] = getDefinitionByName("Fla_Chicken_Png") as Class;
         this.resourceDic["Fla_Chicken_Harvest_Png"] = getDefinitionByName("Fla_Chicken_Harvest_Png") as Class;
         this.resourceDic["Fla_Marble_Png"] = getDefinitionByName("Fla_Marble_Png") as Class;
         this.resourceDic["Fla_Marble_Harvest_Png"] = getDefinitionByName("Fla_Marble_Harvest_Png") as Class;
         this.resourceDic["Fla_Pig_Png"] = getDefinitionByName("Fla_Pig_Png") as Class;
         this.resourceDic["Fla_Pig_Harvest_Png"] = getDefinitionByName("Fla_Pig_Harvest_Png") as Class;
         this.resourceDic["Fla_SandStone_Png"] = getDefinitionByName("Fla_SandStone_Png") as Class;
         this.resourceDic["Fla_SandStone_Harvest_Png"] = getDefinitionByName("Fla_SandStone_Harvest_Png") as Class;
         this.resourceDic["Fla_Sheep_Png"] = getDefinitionByName("Fla_Sheep_Png") as Class;
         this.resourceDic["Fla_Sheep_Harvest_Png"] = getDefinitionByName("Fla_Sheep_Harvest_Png") as Class;
      }
   }
}

