package
{
   import flash.display.*;
   import flash.utils.*;
   
   [SWF(width="1000",height="560",backgroundColor="#000000",frameRate="24")]
   public class topButtonCtrl extends MovieClip
   {
      
      public var resourceDic:Dictionary;
      
      public function topButtonCtrl()
      {
         super();
         this.resourceDic = new Dictionary();
         this.resourceDic["SJ_GPActivity_Btn"] = getDefinitionByName("SJ_GPActivity_Btn") as Class;
         this.resourceDic["SJ_QuesGold_Btn"] = getDefinitionByName("SJ_QuesGold_Btn") as Class;
         this.resourceDic["SJ_FoodTemptation_Btn"] = getDefinitionByName("SJ_FoodTemptation_Btn") as Class;
         this.resourceDic["SJ_TopRenxing_Btn"] = getDefinitionByName("SJ_TopRenxing_Btn") as Class;
         this.resourceDic["SJ_TopChristmas2014_Btn"] = getDefinitionByName("SJ_TopChristmas2014_Btn") as Class;
         this.resourceDic["SJ_FlipCard_Btn"] = getDefinitionByName("SJ_FlipCard_Btn") as Class;
         this.resourceDic["SJ_TopNewSuit_Btn"] = getDefinitionByName("SJ_TopNewSuit_Btn") as Class;
         this.resourceDic["SJ_TopYuandan_Btn"] = getDefinitionByName("SJ_TopYuandan_Btn") as Class;
         this.resourceDic["Fla_New_Mc"] = getDefinitionByName("Fla_New_Mc") as Class;
         this.resourceDic["Fla_TopCatchCat_Btn"] = getDefinitionByName("Fla_TopCatchCat_Btn") as Class;
         this.resourceDic["Fla_FirstRechargeQuestion_Btn"] = getDefinitionByName("Fla_FirstRechargeQuestion_Btn") as Class;
         this.resourceDic["SJ_InviteFriends_Button"] = getDefinitionByName("SJ_InviteFriends_Button") as Class;
         this.resourceDic["SJ_TopNation_Invest"] = getDefinitionByName("SJ_TopNation_Invest") as Class;
         this.resourceDic["Fla_RewardHint_Mc"] = getDefinitionByName("Fla_RewardHint_Mc") as Class;
         this.resourceDic["SJ_TopFirstCharge_Btn"] = getDefinitionByName("SJ_TopFirstCharge_Btn") as Class;
         this.resourceDic["SJ_TopTigerMachine_Btn"] = getDefinitionByName("SJ_TopTigerMachine_Btn") as Class;
         this.resourceDic["SJ_Favorite_Btn"] = getDefinitionByName("SJ_Favorite_Btn") as Class;
         this.resourceDic["SJ_TopTaoyuan72_Btn"] = getDefinitionByName("SJ_TopTaoyuan72_Btn") as Class;
         this.resourceDic["SJ_TopBLSUpgrade_Btn"] = getDefinitionByName("SJ_TopBLSUpgrade_Btn") as Class;
         this.resourceDic["SJ_TopLatestActivity_Btn"] = getDefinitionByName("SJ_TopLatestActivity_Btn") as Class;
         this.resourceDic["SJ_TopLatestActivity_BtnNew"] = getDefinitionByName("SJ_TopLatestActivity_BtnNew") as Class;
         this.resourceDic["SJ_SportGame_Btn"] = getDefinitionByName("SJ_SportGame_Btn") as Class;
         this.resourceDic["SJ_TopOldPlayer_Btn"] = getDefinitionByName("SJ_TopOldPlayer_Btn") as Class;
         this.resourceDic["SJ_FashionActivity_Btn"] = getDefinitionByName("SJ_FashionActivity_Btn") as Class;
         this.resourceDic["SJ_MieMieYear_Btn"] = getDefinitionByName("SJ_MieMieYear_Btn") as Class;
         this.resourceDic["SJ_AchieveTask_Btn"] = getDefinitionByName("SJ_AchieveTask_Btn") as Class;
         this.resourceDic["SJ_TopAwake_Btn"] = getDefinitionByName("SJ_TopAwake_Btn") as Class;
         this.resourceDic["SJ_ReDian_Btn"] = getDefinitionByName("SJ_ReDian_Btn") as Class;
         this.resourceDic["SJ_ChuoChuoWo_Btn"] = getDefinitionByName("SJ_ChuoChuoWo_Btn") as Class;
         this.resourceDic["SJ_Fashion_Btn"] = getDefinitionByName("SJ_Fashion_Btn") as Class;
         this.resourceDic["SJ_SecretShop_Btn"] = getDefinitionByName("SJ_SecretShop_Btn") as Class;
         this.resourceDic["SJ_Traveler_Btn"] = getDefinitionByName("SJ_Traveler_Btn") as Class;
         this.resourceDic["SJ_CandyActivity_Btn"] = getDefinitionByName("SJ_CandyActivity_Btn") as Class;
         this.resourceDic["SJ_Dongzhou_Btn"] = getDefinitionByName("SJ_Dongzhou_Btn") as Class;
         this.resourceDic["SJ_Zongzi_Btn"] = getDefinitionByName("SJ_Zongzi_Btn") as Class;
         this.resourceDic["SJ_Anniversary_Btn"] = getDefinitionByName("SJ_Anniversary_Btn") as Class;
         this.resourceDic["SJ_ScrapeSoul_Btn"] = getDefinitionByName("SJ_ScrapeSoul_Btn") as Class;
         this.resourceDic["SJ_ExpedTree_Btn"] = getDefinitionByName("SJ_ExpedTree_Btn") as Class;
         this.resourceDic["SJ_TopPKRace_Btn"] = getDefinitionByName("SJ_TopPKRace_Btn") as Class;
         this.resourceDic["SJ_EXPBuff_Btn"] = getDefinitionByName("SJ_EXPBuff_Btn") as Class;
         this.resourceDic["SJ_Foodie_Btn"] = getDefinitionByName("SJ_Foodie_Btn") as Class;
         this.resourceDic["SJ_OrderDiscount_Btn"] = getDefinitionByName("SJ_OrderDiscount_Btn") as Class;
         this.resourceDic["SJ_CaoCaoMa_Btn"] = getDefinitionByName("SJ_CaoCaoMa_Btn") as Class;
         this.resourceDic["SJ_WeekCharge_Btn"] = getDefinitionByName("SJ_WeekCharge_Btn") as Class;
         this.resourceDic["SJ_WalkedSoul_Btn"] = getDefinitionByName("SJ_WalkedSoul_Btn") as Class;
         this.resourceDic["SJ_StarImage_Btn"] = getDefinitionByName("SJ_StarImage_Btn") as Class;
         this.resourceDic["SJ_HalloWmas_Btn"] = getDefinitionByName("SJ_HalloWmas_Btn") as Class;
         this.resourceDic["SJ_Shoot_Btn"] = getDefinitionByName("SJ_Shoot_Btn") as Class;
         this.resourceDic["SJ_DestinyTrial_Btn"] = getDefinitionByName("SJ_DestinyTrial_Btn") as Class;
         this.resourceDic["SJ_HellSevenGod_Btn"] = getDefinitionByName("SJ_HellSevenGod_Btn") as Class;
         this.resourceDic["SJ_SolatermGiftBag_Btn"] = getDefinitionByName("SJ_SolatermGiftBag_Btn") as Class;
         this.resourceDic["SJ_FixGun_Btn"] = getDefinitionByName("SJ_FixGun_Btn") as Class;
         this.resourceDic["SJ_Xiayi_Btn"] = getDefinitionByName("SJ_Xiayi_Btn") as Class;
         this.resourceDic["SJ_Drive_Year_Deast"] = getDefinitionByName("SJ_Drive_Year_Deast") as Class;
         this.resourceDic["SJ_TopBeastRace_Btn"] = getDefinitionByName("SJ_TopBeastRace_Btn") as Class;
         this.resourceDic["Fla_ButtonHide_Mc"] = getDefinitionByName("Fla_ButtonHide_Mc") as Class;
         this.resourceDic["SJ_TopZhanGui_Btn"] = getDefinitionByName("SJ_TopZhanGui_Btn") as Class;
         this.resourceDic["SJ_SoulStagePay_Btn"] = getDefinitionByName("SJ_SoulStagePay_Btn") as Class;
         this.resourceDic["SJ_oldItemExchange_Btn"] = getDefinitionByName("SJ_oldItemExchange_Btn") as Class;
         this.resourceDic["SJ_ExchangMobile_Btn"] = getDefinitionByName("SJ_ExchangMobile_Btn") as Class;
         this.resourceDic["SJ_Skin_Activity"] = getDefinitionByName("SJ_Skin_Activity") as Class;
         this.resourceDic["SJ_BeastActivity_Btn"] = getDefinitionByName("SJ_BeastActivity_Btn") as Class;
         this.resourceDic["SJ_WeaponLotter_Btn"] = getDefinitionByName("SJ_WeaponLotter_Btn") as Class;
         this.resourceDic["SJ_GhostPractice_Btn"] = getDefinitionByName("SJ_GhostPractice_Btn") as Class;
         this.resourceDic["SJ_PlantTree_Btn"] = getDefinitionByName("SJ_PlantTree_Btn") as Class;
         this.resourceDic["SJ_BonFire_Btn"] = getDefinitionByName("SJ_BonFire_Btn") as Class;
         this.resourceDic["SJ_FuBaoPoster_Btn"] = getDefinitionByName("SJ_FuBaoPoster_Btn") as Class;
         this.resourceDic["SJ_LaberGlory_Btn"] = getDefinitionByName("SJ_LaberGlory_Btn") as Class;
         this.resourceDic["SJ_Training_Btn"] = getDefinitionByName("SJ_Training_Btn") as Class;
         this.resourceDic["SJ_Auction_Btn"] = getDefinitionByName("SJ_Auction_Btn") as Class;
         this.resourceDic["SJ_FairRace_Btn"] = getDefinitionByName("SJ_FairRace_Btn") as Class;
         this.resourceDic["SJ_MatchingGame_Btn"] = getDefinitionByName("SJ_MatchingGame_Btn") as Class;
         this.resourceDic["SJ_MagicWeekCard_Btn"] = getDefinitionByName("SJ_MagicWeekCard_Btn") as Class;
         this.resourceDic["SJ_NanManCelebration_Btn"] = getDefinitionByName("SJ_NanManCelebration_Btn") as Class;
         this.resourceDic["SJ_SoulBack_Btn"] = getDefinitionByName("SJ_SoulBack_Btn") as Class;
         this.resourceDic["SJ_BecomeStronger_Btn"] = getDefinitionByName("SJ_BecomeStronger_Btn") as Class;
         this.resourceDic["SJ_RedPacket_Btn"] = getDefinitionByName("SJ_RedPacket_Btn") as Class;
         this.resourceDic["SJ_ArenaVote_Btn"] = getDefinitionByName("SJ_ArenaVote_Btn") as Class;
         this.resourceDic["SJ_NewPalyerSave_Btn"] = getDefinitionByName("SJ_NewPalyerSave_Btn") as Class;
         this.resourceDic["SJ_WeekActivity_Limit_Btn"] = getDefinitionByName("SJ_WeekActivity_Limit_Btn") as Class;
         this.resourceDic["SJ_QuicklyEnter_Btn"] = getDefinitionByName("SJ_QuicklyEnter_Btn") as Class;
         this.resourceDic["SJ_LieHun_Btn"] = getDefinitionByName("SJ_LieHun_Btn") as Class;
         this.resourceDic["SJ_XiaoChang_Btn"] = getDefinitionByName("SJ_XiaoChang_Btn") as Class;
         this.resourceDic["SJ_TiandiBaoJian_Btn"] = getDefinitionByName("SJ_TiandiBaoJian_Btn") as Class;
         this.resourceDic["SJ_XuanMingGu_Btn"] = getDefinitionByName("SJ_XuanMingGu_Btn") as Class;
         this.resourceDic["SJ_ZhanHun_Btn"] = getDefinitionByName("SJ_ZhanHun_Btn") as Class;
         this.resourceDic["SJ_YuanHang_Btn"] = getDefinitionByName("SJ_YuanHang_Btn") as Class;
         this.resourceDic["SJ_Activity_Btn"] = getDefinitionByName("SJ_Activity_Btn") as Class;
         this.resourceDic["SJ_ShiLian_Btn"] = getDefinitionByName("SJ_ShiLian_Btn") as Class;
         this.resourceDic["SJ_ChengChi_Btn"] = getDefinitionByName("SJ_ChengChi_Btn") as Class;
         this.resourceDic["SJ_OrbmentStone_Btn"] = getDefinitionByName("SJ_OrbmentStone_Btn") as Class;
         this.resourceDic["SJ_HiddenTreaasure_Btn"] = getDefinitionByName("SJ_HiddenTreaasure_Btn") as Class;
         this.resourceDic["SJ_VeteranReturn_Btn"] = getDefinitionByName("SJ_VeteranReturn_Btn") as Class;
         this.resourceDic["Fla_ButtonHideOfQuicky_Mc"] = getDefinitionByName("Fla_ButtonHideOfQuicky_Mc") as Class;
         this.resourceDic["SJ_TreasureCat_Btn"] = getDefinitionByName("SJ_TreasureCat_Btn") as Class;
         this.resourceDic["SJ_AstrologyMystery_Btn"] = getDefinitionByName("SJ_AstrologyMystery_Btn") as Class;
         this.resourceDic["SJ_ChargeReward_Btn"] = getDefinitionByName("SJ_ChargeReward_Btn") as Class;
         this.resourceDic["SJ_ChargeReward_Btn"] = getDefinitionByName("SJ_ChargeReward_Btn") as Class;
         this.resourceDic["SJ_WuDao_Btn"] = getDefinitionByName("SJ_WuDao_Btn") as Class;
         this.resourceDic["SJ_SINGLE_CHARGE_Btn"] = getDefinitionByName("SJ_SINGLE_CHARGE_Btn") as Class;
         this.resourceDic["SJ_COLLCET_ZHANGLIAO_Btn"] = getDefinitionByName("SJ_COLLCET_ZHANGLIAO_Btn") as Class;
         this.resourceDic["SJ_BOOKAPPOINT_Btn"] = getDefinitionByName("SJ_BOOKAPPOINT_Btn") as Class;
         this.resourceDic["SJ_TelPhoneReward_Btn"] = getDefinitionByName("SJ_TelPhoneReward_Btn") as Class;
         this.resourceDic["SJ_ThirteenHours_Btn"] = getDefinitionByName("SJ_ThirteenHours_Btn") as Class;
         this.resourceDic["SJ_TaoBaoPlan_Btn"] = getDefinitionByName("SJ_TaoBaoPlan_Btn") as Class;
         this.resourceDic["SJ_HotBloodFight_Btn"] = getDefinitionByName("SJ_HotBloodFight_Btn") as Class;
         this.resourceDic["SJ_TaoYuanFuLi_Btn"] = getDefinitionByName("SJ_TaoYuanFuLi_Btn") as Class;
         this.resourceDic["SJ_SEVEN_SIGN_Btn"] = getDefinitionByName("SJ_SEVEN_SIGN_Btn") as Class;
         this.resourceDic["SJ_AdventureContrract_Btn"] = getDefinitionByName("SJ_AdventureContrract_Btn") as Class;
         this.resourceDic["SJ_ChangCheng_Btn"] = getDefinitionByName("SJ_ChangCheng_Btn") as Class;
         this.resourceDic["SJ_MoonReunion_Btn"] = getDefinitionByName("SJ_MoonReunion_Btn") as Class;
         this.resourceDic["SJ_MiZang_Btn"] = getDefinitionByName("SJ_MiZang_Btn") as Class;
         this.resourceDic["SJ_Five_Year_Btn"] = getDefinitionByName("SJ_Five_Year_Btn") as Class;
         this.resourceDic["SJ_Fire_Work_Btn"] = getDefinitionByName("SJ_Fire_Work_Btn") as Class;
         this.resourceDic["SJ_DRAW_LOTS_Btn"] = getDefinitionByName("SJ_DRAW_LOTS_Btn") as Class;
         this.resourceDic["SJ_DesperatePass_Btn"] = getDefinitionByName("SJ_DesperatePass_Btn") as Class;
         this.resourceDic["SJ_NewYear2026_Btn"] = getDefinitionByName("SJ_NewYear2026_Btn") as Class;
         this.resourceDic["SJ_XiLeYuanXiao_Btn"] = getDefinitionByName("SJ_XiLeYuanXiao_Btn") as Class;
         this.resourceDic["SJ_NewYearCharge_Btn"] = getDefinitionByName("SJ_NewYearCharge_Btn") as Class;
         this.resourceDic["SJ_GuardianHeart_Btn"] = getDefinitionByName("SJ_GuardianHeart_Btn") as Class;
         this.resourceDic["SJ_SportChiBi_Btn"] = getDefinitionByName("SJ_SportChiBi_Btn") as Class;
         this.resourceDic["SJ_Wild_Hunter_Btn"] = getDefinitionByName("SJ_Wild_Hunter_Btn") as Class;
         this.resourceDic["SJ_YunTai_Btn"] = getDefinitionByName("SJ_YunTai_Btn") as Class;
         this.resourceDic["SJ_Chaos_Demon_Btn"] = getDefinitionByName("SJ_Chaos_Demon_Btn") as Class;
         this.resourceDic["SJ_QiHunPass_Btn"] = getDefinitionByName("SJ_QiHunPass_Btn") as Class;
         this.resourceDic["Fla_Round_Mc"] = getDefinitionByName("Fla_Round_Mc") as Class;
      }
   }
}

