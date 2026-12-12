package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#000000",frameRate="24")]
   public class GodCamp extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function GodCamp()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["GodCamp_Help_Mc"] = getDefinitionByName("GodCamp_Help_Mc") as Class;
         this.resourceDic["GodCamp_ChangeName_Mc"] = getDefinitionByName("GodCamp_ChangeName_Mc") as Class;
         this.resourceDic["GodCamp_Announcement_Mc"] = getDefinitionByName("GodCamp_Announcement_Mc") as Class;
         this.resourceDic["GodCamp_Donate_Mc"] = getDefinitionByName("GodCamp_Donate_Mc") as Class;
         this.resourceDic["GodCamp_Mission_Mc"] = getDefinitionByName("GodCamp_Mission_Mc") as Class;
         this.resourceDic["GodCamp_Levelup_Mc"] = getDefinitionByName("GodCamp_Levelup_Mc") as Class;
         this.resourceDic["GodCamp_Position_Mc"] = getDefinitionByName("GodCamp_Position_Mc") as Class;
         this.resourceDic["GodCamp_MainView_Mc"] = getDefinitionByName("GodCamp_MainView_Mc") as Class;
         this.resourceDic["GodCamp_1"] = getDefinitionByName("GodCamp_1") as Class;
         this.resourceDic["GodCamp_SubPage_Member"] = getDefinitionByName("GodCamp_SubPage_Member") as Class;
         this.resourceDic["GodCamp_SubPage_Activity"] = getDefinitionByName("GodCamp_SubPage_Activity") as Class;
         this.resourceDic["GodCamp_Buy_Mc"] = getDefinitionByName("GodCamp_Buy_Mc") as Class;
         this.resourceDic["GodCamp_OffLine_Mc"] = getDefinitionByName("GodCamp_OffLine_Mc") as Class;
      }
   }
}

