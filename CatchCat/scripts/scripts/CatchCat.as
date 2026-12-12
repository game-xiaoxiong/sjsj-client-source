package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class CatchCat extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function CatchCat()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["Fla_CatchCatReOpen_Mc"] = getDefinitionByName("Fla_CatchCatReOpen_Mc") as Class;
         this.resourceDic["Fla_CatchCatSendQuestion_Mc"] = getDefinitionByName("Fla_CatchCatSendQuestion_Mc") as Class;
         this.resourceDic["Fla_CatchCatPanel_Mc"] = getDefinitionByName("Fla_CatchCatPanel_Mc") as Class;
         this.resourceDic["catch_cat_bazhuayu"] = getDefinitionByName("catch_cat_bazhuayu") as Class;
         this.resourceDic["catch_cat_red_magpie"] = getDefinitionByName("catch_cat_red_magpie") as Class;
         this.resourceDic["catch_cat_butterfly"] = getDefinitionByName("catch_cat_butterfly") as Class;
         this.resourceDic["catch_cat_yellow_magpie"] = getDefinitionByName("catch_cat_yellow_magpie") as Class;
         this.resourceDic["catch_cat_bascket"] = getDefinitionByName("catch_cat_bascket") as Class;
         this.resourceDic["catch_cat_green_magpie"] = getDefinitionByName("catch_cat_green_magpie") as Class;
         this.resourceDic["catch_cat_strong_bull"] = getDefinitionByName("catch_cat_strong_bull") as Class;
         this.resourceDic["Fla_CatchCatConquer_Png"] = getDefinitionByName("Fla_CatchCatConquer_Png") as Class;
         this.resourceDic["Fla_CatchCatDragonTower_Png"] = getDefinitionByName("Fla_CatchCatDragonTower_Png") as Class;
         this.resourceDic["Fla_CatchCatAdventure_Png"] = getDefinitionByName("Fla_CatchCatAdventure_Png") as Class;
         this.resourceDic["Fla_CatchCatStory_Png"] = getDefinitionByName("Fla_CatchCatStory_Png") as Class;
         this.resourceDic["catch_cat_wu_flag"] = getDefinitionByName("catch_cat_wu_flag") as Class;
         this.resourceDic["catch_cat_magpie_king"] = getDefinitionByName("catch_cat_magpie_king") as Class;
         this.resourceDic["Fla_CatchCatSmallCat_Png"] = getDefinitionByName("Fla_CatchCatSmallCat_Png") as Class;
         this.resourceDic["catch_cat_blue_magpie"] = getDefinitionByName("catch_cat_blue_magpie") as Class;
         this.resourceDic["Fla_CatchCatFind_Png"] = getDefinitionByName("Fla_CatchCatFind_Png") as Class;
         this.resourceDic["Fla_CatchCatBattle_Png"] = getDefinitionByName("Fla_CatchCatBattle_Png") as Class;
      }
   }
}

