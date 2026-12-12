package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="30")]
   public class NewTower extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function NewTower()
      {
         super();
         this.resourceDic["NewTower_LockDoor_Mc"] = getDefinitionByName("NewTower_LockDoor_Mc") as Class;
         this.resourceDic["NewTower_FootPrint_Mc"] = getDefinitionByName("NewTower_FootPrint_Mc") as Class;
         this.resourceDic["New_NSJ_Pata_PowerLeftTime_Spr"] = getDefinitionByName("New_NSJ_Pata_PowerLeftTime_Spr") as Class;
         this.resourceDic["New_NSJ_Pata_LeftTime_Spr"] = getDefinitionByName("New_NSJ_Pata_LeftTime_Spr") as Class;
         this.resourceDic["NSJ_Pata_HeroBoard_Spr"] = getDefinitionByName("NSJ_Pata_HeroBoard_Spr") as Class;
         this.resourceDic["NEW_NSJ_Pata_Reward_Main_Spr"] = getDefinitionByName("NEW_NSJ_Pata_Reward_Main_Spr") as Class;
         this.resourceDic["NEW_NSJ_Pata_Main_Spr"] = getDefinitionByName("NEW_NSJ_Pata_Main_Spr") as Class;
         this.resourceDic["NewTower_Floor_Btn"] = getDefinitionByName("NewTower_Floor_Btn") as Class;
         this.resourceDic["NewTower_Letter"] = getDefinitionByName("NewTower_Letter") as Class;
         this.resourceDic["NewTower_ClearGp_Mc"] = getDefinitionByName("NewTower_ClearGp_Mc") as Class;
         this.resourceDic["NewTower_ClearReward_Mc"] = getDefinitionByName("NewTower_ClearReward_Mc") as Class;
         this.resourceDic["NewTower_ClearProgress_Mc"] = getDefinitionByName("NewTower_ClearProgress_Mc") as Class;
         this.resourceDic["NSJ_Pata_Num"] = getDefinitionByName("NSJ_Pata_Num") as Class;
      }
   }
}

