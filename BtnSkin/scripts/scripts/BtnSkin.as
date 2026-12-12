package
{
   import flash.display.MovieClip;
   import flash.utils.Dictionary;
   import flash.utils.getDefinitionByName;
   
   [SWF(width="550",height="400",backgroundColor="#ffffff",frameRate="24")]
   public class BtnSkin extends MovieClip
   {
      
      public var resourceDic:Dictionary = new Dictionary();
      
      public function BtnSkin()
      {
         super();
         this.resourceDic["BtnSkin_Dream_XX"] = getDefinitionByName("BtnSkin_Dream_XX") as Class;
         this.resourceDic["BtnSkin_ShortCut_VIP"] = getDefinitionByName("BtnSkin_ShortCut_VIP") as Class;
         this.resourceDic["BtnSkin_Gphone_Normal_G"] = getDefinitionByName("BtnSkin_Gphone_Normal_G") as Class;
         this.resourceDic["BtnSkin_Gphone_Full_G"] = getDefinitionByName("BtnSkin_Gphone_Full_G") as Class;
         this.resourceDic["BtnSkin_ShortCut_HidePlayer"] = getDefinitionByName("BtnSkin_ShortCut_HidePlayer") as Class;
         this.resourceDic["BtnSkin_ShortCut_Sound"] = getDefinitionByName("BtnSkin_ShortCut_Sound") as Class;
         this.resourceDic["BtnSkin_ShortCut_BackPack"] = getDefinitionByName("BtnSkin_ShortCut_BackPack") as Class;
         this.resourceDic["BtnSkin_ShortCut_Achievement"] = getDefinitionByName("BtnSkin_ShortCut_Achievement") as Class;
         this.resourceDic["BtnSkin_ShortCut_Forge"] = getDefinitionByName("BtnSkin_ShortCut_Forge") as Class;
         this.resourceDic["BtnSkin_ShortCut_Friend"] = getDefinitionByName("BtnSkin_ShortCut_Friend") as Class;
         this.resourceDic["SJ_Activity_Button"] = getDefinitionByName("SJ_Activity_Button") as Class;
         this.resourceDic["BtnSkin_ShortCut_Pet"] = getDefinitionByName("BtnSkin_ShortCut_Pet") as Class;
         this.resourceDic["BtnSkin_ShortCut_Task"] = getDefinitionByName("BtnSkin_ShortCut_Task") as Class;
         this.resourceDic["BtnSkin_ShortCut_NewsPaper"] = getDefinitionByName("BtnSkin_ShortCut_NewsPaper") as Class;
         this.resourceDic["BtnSkin_ShortCut_PaTaBtn"] = getDefinitionByName("BtnSkin_ShortCut_PaTaBtn") as Class;
         this.resourceDic["BtnSkin_ShortCut_Soul"] = getDefinitionByName("BtnSkin_ShortCut_Soul") as Class;
         this.resourceDic["BtnSkin_ShortCut_Team"] = getDefinitionByName("BtnSkin_ShortCut_Team") as Class;
         this.resourceDic["SJ_GPhone_FeedBtn_Up"] = getDefinitionByName("SJ_GPhone_FeedBtn_Up") as Class;
         this.resourceDic["SJ_GPhone_FeedBtn_Over"] = getDefinitionByName("SJ_GPhone_FeedBtn_Over") as Class;
         this.resourceDic["SJ_GPhone_SealBtn_Up"] = getDefinitionByName("SJ_GPhone_SealBtn_Up") as Class;
         this.resourceDic["SJ_GPhone_SealBtn_Over"] = getDefinitionByName("SJ_GPhone_SealBtn_Over") as Class;
         this.resourceDic["SJ_GPhone_SkillBtn_Up"] = getDefinitionByName("SJ_GPhone_SkillBtn_Up") as Class;
         this.resourceDic["SJ_GPhone_SkillBtn_Over"] = getDefinitionByName("SJ_GPhone_SkillBtn_Over") as Class;
         this.resourceDic["BtnSkin_Gphone_SuperGphone"] = getDefinitionByName("BtnSkin_Gphone_SuperGphone") as Class;
         this.resourceDic["BtnSkin_Soul_FightBtn_Sel"] = getDefinitionByName("BtnSkin_Soul_FightBtn_Sel") as Class;
         this.resourceDic["BtnSkin_Gphone_Map"] = getDefinitionByName("BtnSkin_Gphone_Map") as Class;
         this.resourceDic["BtnSkin_Soul_FightBtn_Up"] = getDefinitionByName("BtnSkin_Soul_FightBtn_Up") as Class;
         this.resourceDic["BtnSkin_Soul_FightBtn_Over"] = getDefinitionByName("BtnSkin_Soul_FightBtn_Over") as Class;
         this.resourceDic["BtnSkin_Gphone_ChangeLine"] = getDefinitionByName("BtnSkin_Gphone_ChangeLine") as Class;
         this.resourceDic["SJ_mapBar_HidePlayer"] = getDefinitionByName("SJ_mapBar_HidePlayer") as Class;
         this.resourceDic["SJ_Gphone_Setting_Up"] = getDefinitionByName("SJ_Gphone_Setting_Up") as Class;
         this.resourceDic["SJ_Gphone_Setting_Over"] = getDefinitionByName("SJ_Gphone_Setting_Over") as Class;
         this.resourceDic["SJ_Gphone_Mail_Up"] = getDefinitionByName("SJ_Gphone_Mail_Up") as Class;
         this.resourceDic["SJ_Gphone_Mail_Over"] = getDefinitionByName("SJ_Gphone_Mail_Over") as Class;
         this.resourceDic["BtnSkin_Gphone_Friend"] = getDefinitionByName("BtnSkin_Gphone_Friend") as Class;
         this.resourceDic["BtnSkin_Gphone_Soul"] = getDefinitionByName("BtnSkin_Gphone_Soul") as Class;
         this.resourceDic["BtnSkin_Gphone_SoulCompose"] = getDefinitionByName("BtnSkin_Gphone_SoulCompose") as Class;
         this.resourceDic["BtnSkin_Gphone_Btn_Up"] = getDefinitionByName("BtnSkin_Gphone_Btn_Up") as Class;
         this.resourceDic["BtnSkin_Gphone_Btn_Over"] = getDefinitionByName("BtnSkin_Gphone_Btn_Over") as Class;
         this.resourceDic["BtnSkin_Gphone_Btn_Down"] = getDefinitionByName("BtnSkin_Gphone_Btn_Down") as Class;
      }
   }
}

