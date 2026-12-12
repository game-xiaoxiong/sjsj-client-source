package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="1000",height="560",backgroundColor="#ffffff",frameRate="24")]
   public class GPPanel extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function GPPanel()
      {
         super();
         this.resourceDic["Fla_GPPanel"] = getDefinitionByName("Fla_GPPanel") as Class;
         this.resourceDic["Fla_GPQuickBuyPanel"] = getDefinitionByName("Fla_GPQuickBuyPanel") as Class;
         this.resourceDic["Fla_GPInformPanel"] = getDefinitionByName("Fla_GPInformPanel") as Class;
         this.resourceDic["Fla_GPQuickLevelUp"] = getDefinitionByName("Fla_GPQuickLevelUp") as Class;
         this.resourceDic["GP_RIGHT10_TEXT_Png"] = getDefinitionByName("GP_RIGHT10_TEXT_Png") as Class;
         this.resourceDic["GP_RIGHT1_TEXT_Png"] = getDefinitionByName("GP_RIGHT1_TEXT_Png") as Class;
         this.resourceDic["GP_RIGHT2_TEXT_Png"] = getDefinitionByName("GP_RIGHT2_TEXT_Png") as Class;
         this.resourceDic["GP_RIGHT3_TEXT_Png"] = getDefinitionByName("GP_RIGHT3_TEXT_Png") as Class;
         this.resourceDic["GP_RIGHT4_TEXT_Png"] = getDefinitionByName("GP_RIGHT4_TEXT_Png") as Class;
         this.resourceDic["GP_RIGHT5_TEXT_Png"] = getDefinitionByName("GP_RIGHT5_TEXT_Png") as Class;
         this.resourceDic["GP_RIGHT6_TEXT_Png"] = getDefinitionByName("GP_RIGHT6_TEXT_Png") as Class;
         this.resourceDic["GP_RIGHT7_TEXT_Png"] = getDefinitionByName("GP_RIGHT7_TEXT_Png") as Class;
         this.resourceDic["GP_RIGHT8_TEXT_Png"] = getDefinitionByName("GP_RIGHT8_TEXT_Png") as Class;
         this.resourceDic["GP_RIGHT9_TEXT_Png"] = getDefinitionByName("GP_RIGHT9_TEXT_Png") as Class;
         this.resourceDic["Fla_Icon_GPHalfyearCard"] = getDefinitionByName("Fla_Icon_GPHalfyearCard") as Class;
         this.resourceDic["Fla_Icon_GPSeasonCard"] = getDefinitionByName("Fla_Icon_GPSeasonCard") as Class;
         this.resourceDic["Fla_Icon_GPYearCard"] = getDefinitionByName("Fla_Icon_GPYearCard") as Class;
         this.resourceDic["Fla_Icon_GPMonthCard"] = getDefinitionByName("Fla_Icon_GPMonthCard") as Class;
      }
   }
}

