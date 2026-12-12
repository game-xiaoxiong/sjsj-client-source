package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="550",height="400",backgroundColor="#000000",frameRate="24")]
   public class newInterface extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function newInterface()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_Common_Item_God"] = getDefinitionByName("SJ_Common_Item_God") as Class;
         this.resourceDic["NewInterface_GridLight_Mc"] = getDefinitionByName("NewInterface_GridLight_Mc") as Class;
         this.resourceDic["Fla_LeavePass_Mc"] = getDefinitionByName("Fla_LeavePass_Mc") as Class;
         this.resourceDic["Fla_PreventIndulge_Clock"] = getDefinitionByName("Fla_PreventIndulge_Clock") as Class;
         this.resourceDic["Fla_AdventureRewardHint_mc"] = getDefinitionByName("Fla_AdventureRewardHint_mc") as Class;
         this.resourceDic["NewInterface_MaterialPack_Btn"] = getDefinitionByName("NewInterface_MaterialPack_Btn") as Class;
         this.resourceDic["NewInterface_MessageGP_Btn"] = getDefinitionByName("NewInterface_MessageGP_Btn") as Class;
         this.resourceDic["NewInterface_SecretShop_Btn"] = getDefinitionByName("NewInterface_SecretShop_Btn") as Class;
         this.resourceDic["NewInterface_WindowShopBuy_mc"] = getDefinitionByName("NewInterface_WindowShopBuy_mc") as Class;
         this.resourceDic["NewInterface_LightBlast_Mc"] = getDefinitionByName("NewInterface_LightBlast_Mc") as Class;
         this.resourceDic["NewInterface_LightAppear_Mc"] = getDefinitionByName("NewInterface_LightAppear_Mc") as Class;
         this.resourceDic["NewInterface_LightFly_Mc"] = getDefinitionByName("NewInterface_LightFly_Mc") as Class;
         this.resourceDic["NewInterface_BallDisappear_Mc"] = getDefinitionByName("NewInterface_BallDisappear_Mc") as Class;
         this.resourceDic["NewInterface_MessageSunRuAwake_Btn"] = getDefinitionByName("NewInterface_MessageSunRuAwake_Btn") as Class;
         this.resourceDic["NewInterface_Message_GodCamp"] = getDefinitionByName("NewInterface_Message_GodCamp") as Class;
         this.resourceDic["NSJ_NewsPaper_Complete_Btn"] = getDefinitionByName("NSJ_NewsPaper_Complete_Btn") as Class;
         this.resourceDic["NewInterface_BuyAndUse_mc"] = getDefinitionByName("NewInterface_BuyAndUse_mc") as Class;
         this.resourceDic["NewInterface_Message_SportGame"] = getDefinitionByName("NewInterface_Message_SportGame") as Class;
         this.resourceDic["NewInterface_Message_Yecha"] = getDefinitionByName("NewInterface_Message_Yecha") as Class;
         this.resourceDic["newInterface_vip_icon0"] = getDefinitionByName("newInterface_vip_icon0") as Class;
         this.resourceDic["newInterface_vip_icon1"] = getDefinitionByName("newInterface_vip_icon1") as Class;
         this.resourceDic["newInterface_vip_icon10"] = getDefinitionByName("newInterface_vip_icon10") as Class;
         this.resourceDic["newInterface_vip_icon2"] = getDefinitionByName("newInterface_vip_icon2") as Class;
         this.resourceDic["newInterface_vip_icon3"] = getDefinitionByName("newInterface_vip_icon3") as Class;
         this.resourceDic["newInterface_vip_icon4"] = getDefinitionByName("newInterface_vip_icon4") as Class;
         this.resourceDic["newInterface_vip_icon5"] = getDefinitionByName("newInterface_vip_icon5") as Class;
         this.resourceDic["newInterface_vip_icon6"] = getDefinitionByName("newInterface_vip_icon6") as Class;
         this.resourceDic["newInterface_vip_icon7"] = getDefinitionByName("newInterface_vip_icon7") as Class;
         this.resourceDic["newInterface_vip_icon8"] = getDefinitionByName("newInterface_vip_icon8") as Class;
         this.resourceDic["newInterface_vip_icon9"] = getDefinitionByName("newInterface_vip_icon9") as Class;
         this.resourceDic["newInterface_vip_icon11"] = getDefinitionByName("newInterface_vip_icon11") as Class;
         this.resourceDic["newInterface_vip_icon12"] = getDefinitionByName("newInterface_vip_icon12") as Class;
         this.resourceDic["NewInterface_RedNum0_Png"] = getDefinitionByName("NewInterface_RedNum0_Png") as Class;
         this.resourceDic["NewInterface_RedNum1_Png"] = getDefinitionByName("NewInterface_RedNum1_Png") as Class;
         this.resourceDic["NewInterface_RedNum2_Png"] = getDefinitionByName("NewInterface_RedNum2_Png") as Class;
         this.resourceDic["NewInterface_RedNum3_Png"] = getDefinitionByName("NewInterface_RedNum3_Png") as Class;
         this.resourceDic["NewInterface_RedNum4_Png"] = getDefinitionByName("NewInterface_RedNum4_Png") as Class;
         this.resourceDic["NewInterface_RedNum5_Png"] = getDefinitionByName("NewInterface_RedNum5_Png") as Class;
         this.resourceDic["NewInterface_RedNum6_Png"] = getDefinitionByName("NewInterface_RedNum6_Png") as Class;
         this.resourceDic["NewInterface_RedNum7_Png"] = getDefinitionByName("NewInterface_RedNum7_Png") as Class;
         this.resourceDic["NewInterface_RedNum8_Png"] = getDefinitionByName("NewInterface_RedNum8_Png") as Class;
         this.resourceDic["NewInterface_RedNum9_Png"] = getDefinitionByName("NewInterface_RedNum9_Png") as Class;
         this.resourceDic["NSJ_Key_Button"] = getDefinitionByName("NSJ_Key_Button") as Class;
         this.resourceDic["NewInterface_GoldNum+_Png"] = getDefinitionByName("NewInterface_GoldNum+_Png") as Class;
         this.resourceDic["NewInterface_GoldNum0_Png"] = getDefinitionByName("NewInterface_GoldNum0_Png") as Class;
         this.resourceDic["NewInterface_GoldNum1_Png"] = getDefinitionByName("NewInterface_GoldNum1_Png") as Class;
         this.resourceDic["NewInterface_GoldNum2_Png"] = getDefinitionByName("NewInterface_GoldNum2_Png") as Class;
         this.resourceDic["NewInterface_GoldNum3_Png"] = getDefinitionByName("NewInterface_GoldNum3_Png") as Class;
         this.resourceDic["NewInterface_GoldNum4_Png"] = getDefinitionByName("NewInterface_GoldNum4_Png") as Class;
         this.resourceDic["NewInterface_GoldNum5_Png"] = getDefinitionByName("NewInterface_GoldNum5_Png") as Class;
         this.resourceDic["NewInterface_GoldNum6_Png"] = getDefinitionByName("NewInterface_GoldNum6_Png") as Class;
         this.resourceDic["NewInterface_GoldNum7_Png"] = getDefinitionByName("NewInterface_GoldNum7_Png") as Class;
         this.resourceDic["NewInterface_GoldNum8_Png"] = getDefinitionByName("NewInterface_GoldNum8_Png") as Class;
         this.resourceDic["NewInterface_GoldNum9_Png"] = getDefinitionByName("NewInterface_GoldNum9_Png") as Class;
         this.resourceDic["SJ_SoulPalace_ExpNumber"] = getDefinitionByName("SJ_SoulPalace_ExpNumber") as Class;
         this.resourceDic["NSJ_UILoad_Frame_PNG"] = getDefinitionByName("NSJ_UILoad_Frame_PNG") as Class;
         this.resourceDic["NewInterface_BlueNum0_Png"] = getDefinitionByName("NewInterface_BlueNum0_Png") as Class;
         this.resourceDic["NewInterface_BlueNum1_Png"] = getDefinitionByName("NewInterface_BlueNum1_Png") as Class;
         this.resourceDic["NewInterface_BlueNum2_Png"] = getDefinitionByName("NewInterface_BlueNum2_Png") as Class;
         this.resourceDic["NewInterface_BlueNum3_Png"] = getDefinitionByName("NewInterface_BlueNum3_Png") as Class;
         this.resourceDic["NewInterface_BlueNum4_Png"] = getDefinitionByName("NewInterface_BlueNum4_Png") as Class;
         this.resourceDic["NewInterface_BlueNum5_Png"] = getDefinitionByName("NewInterface_BlueNum5_Png") as Class;
         this.resourceDic["NewInterface_BlueNum6_Png"] = getDefinitionByName("NewInterface_BlueNum6_Png") as Class;
         this.resourceDic["NewInterface_BlueNum7_Png"] = getDefinitionByName("NewInterface_BlueNum7_Png") as Class;
         this.resourceDic["NewInterface_BlueNum8_Png"] = getDefinitionByName("NewInterface_BlueNum8_Png") as Class;
         this.resourceDic["NewInterface_BlueNum9_Png"] = getDefinitionByName("NewInterface_BlueNum9_Png") as Class;
         this.resourceDic["NSJ_UILoad_Bar_PNG"] = getDefinitionByName("NSJ_UILoad_Bar_PNG") as Class;
         this.resourceDic["Fla_Icon_GP0_Png"] = getDefinitionByName("Fla_Icon_GP0_Png") as Class;
         this.resourceDic["Fla_Icon_GP1_Png"] = getDefinitionByName("Fla_Icon_GP1_Png") as Class;
         this.resourceDic["Fla_Icon_GP2_Png"] = getDefinitionByName("Fla_Icon_GP2_Png") as Class;
         this.resourceDic["Fla_Icon_GP3_Png"] = getDefinitionByName("Fla_Icon_GP3_Png") as Class;
         this.resourceDic["Fla_Icon_GP4_Png"] = getDefinitionByName("Fla_Icon_GP4_Png") as Class;
         this.resourceDic["Fla_Icon_GP5_Png"] = getDefinitionByName("Fla_Icon_GP5_Png") as Class;
         this.resourceDic["Fla_Icon_GP6_Png"] = getDefinitionByName("Fla_Icon_GP6_Png") as Class;
         this.resourceDic["Fla_Icon_GP7_Png"] = getDefinitionByName("Fla_Icon_GP7_Png") as Class;
         this.resourceDic["Fla_Icon_GP8_Png"] = getDefinitionByName("Fla_Icon_GP8_Png") as Class;
         this.resourceDic["Fla_Icon_GP9_Png"] = getDefinitionByName("Fla_Icon_GP9_Png") as Class;
         this.resourceDic["Fla_Icon_GP10_Png"] = getDefinitionByName("Fla_Icon_GP10_Png") as Class;
         this.resourceDic["Fla_Icon_GP11_Png"] = getDefinitionByName("Fla_Icon_GP11_Png") as Class;
         this.resourceDic["Fla_Icon_GP12_Png"] = getDefinitionByName("Fla_Icon_GP12_Png") as Class;
      }
   }
}

