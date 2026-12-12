package ui.topButton
{
   import Loading.LoadingConf;
   import cfg.Global;
   import control.AchieveControl;
   import control.catchCat.CatchCatModule;
   import control.practiceTower.PracticeTowerControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import control.worldBoss.WorldBossControl;
   import data.GameData;
   import data.LogOnData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import event.LocalEvent;
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.BeastRace.BeastRaceControl;
   import func.GeneralRanking.GeneralRankingControl;
   import func.HiddenTreasure.HiddenTreasureControl;
   import func.MieMieYear.MieMieYearControl;
   import func.OldPlayerBack.OldPlayerBackControl;
   import func.OrbmentStoneActivity.OrbmentStoneControl;
   import func.PKRace.PKRaceControl;
   import func.StarImage.StarImageControl;
   import func.TaoBaoPlan.TaoBaoPlanControl;
   import func.ThirteenHours.ThirteenHoursControl;
   import func.TurnWasteIntoTreasure.TurnWasteControl;
   import func.VeteranReturn.VeteranReturnControl;
   import func.WeekRecharge.WeekRrchareControl;
   import func.ZhouYuActivity.ZhouYuActivityControl;
   import func.adventureContract.AdventureContractControl;
   import func.anniversary2.Anniversary2Controller;
   import func.areavote.AreaVoteControll;
   import func.awake.AwakeControll;
   import func.catchAGhost.CatchAGhostControl;
   import func.changcheng.ChangChengControl;
   import func.chaosDemo.ChaosDemoControl;
   import func.chengong.ChenGongController;
   import func.childrenplay.ChlidrenplayController;
   import func.christmas2014.Christmas2014PanelControl;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   import func.desperatePass.DesperatePassControl;
   import func.destinyTrial.DestinyTrialControl;
   import func.dongzhuoExchange.TravelerActivity;
   import func.drawlots.DrawLotsControl;
   import func.driveYearBeast.DriveYearBeastControl;
   import func.expedTreeman.ExpedTreemanControl;
   import func.fireWork.FireWorkControl;
   import func.fixGun.FixGunControl;
   import func.gpActivity._20140919.GPActivity20140919Control;
   import func.guardianHeart.GuardianHeartControl;
   import func.horoscope.HoroscopeControl;
   import func.hotBloodFight.HotBloodFightControl;
   import func.hotactivity.HotActivityController;
   import func.kingdom.KingdomModule;
   import func.kingdom.ghostInvasion.GhostInvasionControl;
   import func.kongmingLatern.KongmingLaternControl;
   import func.lingJu.LingJuControl;
   import func.luckySoul.LuckySoulControl;
   import func.magicWeekActivity.MagicWeekActivityControl;
   import func.mallActivity.fashionActivity.MallFashionActivityControl;
   import func.mizang.MiZangControl;
   import func.moonReunion.MoonReunionControl;
   import func.nation.invest.NationInvestControl;
   import func.newYear2026.NewYear2026Control;
   import func.newYearCharge.NewYearChargeControl;
   import func.planttree.PlantTreeControll;
   import func.pumpkinCity.PumpkinCityModule;
   import func.secretShop.SecretShopControl;
   import func.secretTreasure.SecretTreasureControl;
   import func.sevenDay.SevenDayControl;
   import func.shootGame.ShootGameControl;
   import func.signIn.nationday.NationDay20140928Control;
   import func.skinReserveActivity.SkinReserveControl;
   import func.solaTermGiftBag.SolaTermGiftBagControl;
   import func.soulLevelReward.SoulLevelRewardModule;
   import func.soulWalked.SoulWalkedControl;
   import func.specialReward.SpecialRewardControl;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.protocal.SportSend;
   import func.springSoulBack.SpringSoulBackModule;
   import func.springsignin.SpringSignInControl;
   import func.taoYuanFuLi.TaoYuanFuLiControl;
   import func.testQuestion.LiuShanQuestionModule;
   import func.theRevenant.TheRevenantControl;
   import func.treasureCat.TreasureCatControl;
   import func.weddingSnow.WeddingSnowControl;
   import func.weekActivity.WeekActivityControl;
   import func.wuDao.WuDaoControl;
   import func.xiLeYuanXiao.XiLeYuanXiaoControl;
   import func.yecha.YechaControl;
   import func.yunTai.YunTaiControl;
   import func.zhenZhangLiao.ZhenZhangLiaoControl;
   import funcFreshMan72.FreshMan72Control;
   import module.ModuleManager;
   import module.StaticModule;
   import net.protocol.chuochuowo.Send;
   import net.protocol.godSelected.Send;
   import net.protocol.postNewspaper.Send;
   import net.protocol.soul.Send;
   import newFunc.ActivityControl;
   import newFunc.QixiActivity.QixiActivityControl;
   import newFunc.auction.AuctionControl;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitControl;
   import newFunc.beastWordMap.BeastWorldControl;
   import newFunc.becomeStronger.BecomeStrongerControl;
   import newFunc.bonFire.BonFireControl;
   import newFunc.bookAppoint.BookAppointPanelControl;
   import newFunc.chargeReward.ChargeRewardControl;
   import newFunc.deityWeaponLottery.DeityWeaponLotteryControl;
   import newFunc.dessertIsland.DessertIslandControl;
   import newFunc.fairRace.FairRaceControl;
   import newFunc.fubao.FubaoControl;
   import newFunc.ghostPractice.GhostPracticeControl;
   import newFunc.goldWeaponRise.GoldWeaponRiseControl;
   import newFunc.hellSevenGod.HellSeventGodControl;
   import newFunc.lvBuActivity.LvBuActivityControl;
   import newFunc.newPlayerSave.NewPlayerSaveControl;
   import newFunc.qiHunPass.QiHunPassControl;
   import newFunc.redPacket.RedPacketControl;
   import newFunc.signalCharge.signalChargeControl;
   import newFunc.skinActivity.SkinActivityControl;
   import newFunc.soulInstallment.SoulInstallmentControl;
   import newFunc.telPhoneReward.TelPhoneRewardControl;
   import newFunc.trainingCamp.TrainingCampControl;
   import newFunc.weekActivityLimit.WeekActivityLimitControl;
   import newFunc.worldTreasure.WorldTreasureControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.dinasol.DinasolControl;
   import ui.exChange.ExChangeControl;
   import ui.inviteFriends.InviteFriendsControl;
   import ui.prompt.PromptControl;
   import utils.ConnectLog;
   import utils.DateManage;
   import utils.DisplayTool;
   import utils.easing.TweenUtil;
   import wx.core.UIComponent;
   
   public class TopButtonControl extends UIComponent
   {
      
      private static var g_instance:TopButtonControl;
      
      public static const TASK_BUTTON:int = 0;
      
      public static const PREVENT_INDULGE_CLOCK:int = 1;
      
      public static const ACTIVITY_BUTTON:int = 2;
      
      public static const TOWER_BUTTON:int = 3;
      
      public static const NEWSPAPER_BUTTON:int = 4;
      
      public static const EXCHANGE_BUTTON:int = 5;
      
      public static const CONVERT_BUTTON:int = 6;
      
      public static const ANNIVERSARY_BUTTON:int = 7;
      
      public static const WARDRUM_BUTTON:int = 8;
      
      public static const TREASURE_BUTTON:int = 9;
      
      public static const CATCH_CAT_BUTTON:int = 10;
      
      public static const GP_EXPERIENCE:int = 11;
      
      public static const ACHIEVEMENT_BUTTON:int = 12;
      
      public static const SOUL_FORCE_UNLEASHED:int = 13;
      
      public static const HIT_MAGPIE:int = 14;
      
      public static const ORBMENT_TASK:int = 15;
      
      public static const MID_AUTUMN:int = 17;
      
      public static const CHILDRENS_DAY:int = 18;
      
      public static const HANDBOOK_BUTTON:int = 19;
      
      public static const SPORTCAMP_BUTTON:int = 20;
      
      public static const FIRSTCHARGE_BUTTON:int = 21;
      
      public static const NATION_INVEST:int = 22;
      
      public static const MAGPIE_EXCHANGE:int = 23;
      
      public static const INVITE_FRIENDS:int = 1049;
      
      public static const RED_PACKET:int = 1050;
      
      public static const KILL_GHOST:int = 26;
      
      public static const TIGER_MACHINE:int = 27;
      
      public static const AUTUMN2013:int = 29;
      
      public static const HUNTER:int = 30;
      
      public static const SPIRITFESTIVAL:int = 31;
      
      public static const DINASOULL:int = 32;
      
      public static const CHRISTMASTTREE:int = 33;
      
      public static const TEST_QUESTION:int = 34;
      
      public static const GP_REWARD:int = 35;
      
      public static const SPRINT_SIGN_IN:int = 36;
      
      public static const PLANT_TREE:int = 37;
      
      public static const ZHU_JIAN:int = 38;
      
      public static const FOOL_ACTIVITY:int = 39;
      
      public static const OLD_PLAYER:int = 40;
      
      public static const TAOYUAN_72:int = 41;
      
      public static const MONEY_TREE:int = 43;
      
      public static const KONGMING_LATERN:int = 44;
      
      public static const PUMPKINCITY_BTN:int = 47;
      
      public static const QUESGOLD_BTN:int = 49;
      
      public static const YECHA_BTN:int = 50;
      
      public static const XUEJING_BTN:int = 51;
      
      public static const CHRISTMAS2014:int = 1061;
      
      public static const SPORTGAME:int = 54;
      
      public static const NEW_SUIT:int = 56;
      
      public static const ACHIEVE_TASK:int = 59;
      
      public static const PLAYER_BACK:int = 60;
      
      public static const ACTIVITY_VIEW:int = 61;
      
      public static const PKRACE:int = 63;
      
      public static const EXP_BUFF:int = 64;
      
      public static const EXPED_TREE:int = 68;
      
      public static const WEEKCHARGE:int = 69;
      
      public static const SOUL_WALKED:int = 70;
      
      public static const DESTINY_TRIAL:int = 1039;
      
      public static const GHOST_PRACTICE:int = 1040;
      
      public static const SOLATERNGIFT:int = 73;
      
      public static const EXCHANGEMOBILE:int = 75;
      
      public static const BEAST_RACE:int = 76;
      
      public static const ZHANGUI_KING:int = 77;
      
      public static const BONFIRE:int = 78;
      
      public static const AUCTION:int = 79;
      
      public static const FAIR_RACE:int = 80;
      
      public static const BECOME_STRONGER:int = 81;
      
      public static const NEWPALER_SAVE:int = 82;
      
      public static const WEEKACTIVITY_LIMIT:int = 83;
      
      public static const QUICKLY_ENTER:int = 84;
      
      public static const VETERAN_RETURN:int = 85;
      
      public static const BOOK_APPOINT:int = 86;
      
      public static const HOT_BLOOD:int = 87;
      
      public static const TaoYuan_FuLi:int = 88;
      
      public static const ADVENTURE_CONTRACT:int = 89;
      
      public static const QIHUN_PASS:int = 90;
      
      public static const QUICKLY_ShiLian:int = 1;
      
      public static const QUICKLY_XiaoChang:int = 2;
      
      public static const QUICKLY_ZhanHun:int = 3;
      
      public static const QUICKLY_LieHun:int = 4;
      
      public static const QUICKLY_ChengChi:int = 5;
      
      public static const QUICKLY_Activity:int = 6;
      
      public static const QUICKLY_TianDiBaoJian:int = 7;
      
      public static const QUICKLY_XuanMing:int = 8;
      
      public static const QUICKLY_YuanHang:int = 9;
      
      public static const ALPACA:int = 1001;
      
      public static const GPACTIVITY_BTN:int = 1002;
      
      public static const MIEMIEYEAR:int = 1003;
      
      public static const SECRETSHOP:int = 1004;
      
      public static const BLS_UPGRADE:int = 1005;
      
      public static const HOT_ACTIVITY:int = 1006;
      
      public static const MALLFASHION:int = 1007;
      
      public static const YUANDAN_2015:int = 1008;
      
      public static const DONGZHUO:int = 1009;
      
      public static const Anniversary:int = 1010;
      
      public static const ZONGZI:int = 1011;
      
      public static const CHUOCHUO_BUTTON:int = 1012;
      
      public static const RENXING:int = 1013;
      
      public static const FoodTemptation_Btn:int = 1014;
      
      public static const ORDER_DISCOUNT:int = 1015;
      
      public static const STAR_IMAGE:int = 1017;
      
      public static const FILPCARD:int = 1016;
      
      public static const HELL_SEVEN_GOD:int = 1018;
      
      public static const TRAVELER:int = 1019;
      
      public static const FIXGUN:int = 1021;
      
      public static const XIAYIRANKING:int = 1022;
      
      public static const DRIVEYEARDEAST:int = 1023;
      
      public static const OLDITEMEXCHANGE:int = 1024;
      
      public static const LINGJUACTIVITY:int = 1025;
      
      public static const ZHOUYUACTIVITY:int = 1026;
      
      public static const SHOOT:int = 1027;
      
      public static const REDLINE:int = 1028;
      
      public static const MONOPOLY:int = 1029;
      
      public static const AWAKE_WEAPON:int = 1030;
      
      public static const SCRAPE_SOUL:int = 1031;
      
      public static const AUTUMN_HARVEST_FRUIT:int = 1032;
      
      public static const SOUL_STAGE_PAY:int = 1033;
      
      public static const RESCUE_GHOST:int = 1034;
      
      public static const HALLOWMAS:int = 1035;
      
      public static const SKINACTIVITY:int = 1036;
      
      public static const BEASTACTIVITY:int = 1037;
      
      public static const WEAPONACTIVITY:int = 1038;
      
      public static const PLANTTREE:int = 1041;
      
      public static const FUBAOPOSTER:int = 1042;
      
      public static const TRAINING_CAMP:int = 1043;
      
      public static const LABORGLORY:int = 1044;
      
      public static const WEEKCARD:int = 1045;
      
      public static const CRYSTAL_CARD:int = 1046;
      
      public static const BARBARIAN_CITY:int = 1047;
      
      public static const SOUL_BACK_SURVER:int = 1048;
      
      public static const GOLD_WEAPON_RISE:int = 1051;
      
      public static const ARENA_COMPETITION:int = 1052;
      
      public static const ORBMENT_CASTING:int = 1054;
      
      public static const HIDDEN_TREASURE:int = 1055;
      
      public static const ASTROLOGY_MYSTERY:int = 1056;
      
      public static const TREASURE_CAT:int = 1057;
      
      public static const CHARGEREWARD:int = 1058;
      
      public static const WU_DAO:int = 1059;
      
      public static const SINGLE_CHARGE:int = 1060;
      
      public static const COLLCET_ZHANGLIAO:int = 1062;
      
      public static const TELPHONE_REWARD:int = 1063;
      
      public static const THIRTEEN_HOURS:int = 1064;
      
      public static const TAOBAO_PLAN:int = 1065;
      
      public static const SEVEN_SIGN:int = 1067;
      
      public static const CHANG_CHENG:int = 1068;
      
      public static const MOON_REUNION:int = 1069;
      
      public static const MI_ZANG:int = 1070;
      
      public static const FIVE_YEAR_OORDER:int = 1071;
      
      public static const FIRE_WORK:int = 1072;
      
      public static const WILD_HUNTER:int = 1073;
      
      public static const DRAW_LOTS:int = 1075;
      
      public static const DESPERATE_PASS:int = 1077;
      
      public static const NEW_YEAR:int = 1078;
      
      public static const LANTERN_FESTIVAL:int = 1079;
      
      public static const CHARGE_GIFT:int = 1080;
      
      public static const FULI_CENTER:int = 1081;
      
      public static const CHIBI:int = 1082;
      
      public static const PLATFORM_COMMANDER:int = 1083;
      
      public static const CHAOS_DEMON:int = 1084;
      
      public static const INVEST_MC:int = 0;
      
      public static const CATCH_CAT_NEW:int = 1;
      
      public static const NEWSPAPER_NEW:int = 2;
      
      public static const ACHIEVEMENT_MC:int = 3;
      
      public static const SPORTCAMP_MC:int = 4;
      
      public static const CHUOCHUO_MC:int = 5;
      
      public static const BLS_UPGRADE_MC:int = 6;
      
      public static const GP_REWAR_MC:int = 7;
      
      public static const SPRING_BACK:int = 8;
      
      public static const PALTN_TREE_SIGN:int = 9;
      
      public static const FOOL_SIGN:int = 10;
      
      public static const TAOYUAN_MC:int = 11;
      
      public static const TIGERMACHINE_MC:int = 12;
      
      public static const AWAKE_WEAPON_SIGN:int = 13;
      
      public static const HOT_ACTIVITY_SIGN:int = 14;
      
      public static const LUCKY_SOUL_SIGN:int = 15;
      
      public static const KONGMING_LATERN_SIGN:int = 16;
      
      public static const SOUL_WALKED_MC:int = 17;
      
      public static const DESTINY_TRIAL_MC:int = 18;
      
      public static const WEEKCARD_MC:int = 19;
      
      public static const ORDER_DISCOUNT_MC:int = 20;
      
      public static const FUBAOPOSTER_MC:int = 100;
      
      public static const TRAINING_CAMP_MC:int = 21;
      
      public static const AUCTION_MC:int = 1046;
      
      public static const SOUL_BACK_SURVER_MC:int = 1048;
      
      public static const RED_PACKET_MC:int = 1050;
      
      public static const RED_PACKET_ROUND_MC:int = 1051;
      
      public static const HELL_SEVEN_GOD_MC:int = 101;
      
      public static const CRYSTAL_CARD_MC:int = 102;
      
      public static const ZHOUYUACTIVITY_MC:int = 103;
      
      public static const ZONGZI_MC:int = 104;
      
      public static const AUTUMN_HARVEST_FRUIT_MC:int = 105;
      
      public static const INVITE_FRIENDS_MC:int = 106;
      
      public static const DRIVEYEARDEAST_MC:int = 107;
      
      public static const GOLD_WEAPON_RISE_MC:int = 108;
      
      public static const NEWPALER_SAVE_MC:int = 109;
      
      public static const NEWPALER_SAVE_ROUND_MC:int = 110;
      
      public static const WEEKACTIVITY_LIMIT_MC:int = 111;
      
      public static const WEEKACTIVITY_LIMIT_ROUND_MC:int = 112;
      
      public static const VETERAN_RETURN_MC:int = 113;
      
      public static const VETERAN_RETURN_ROUND_MC:int = 114;
      
      public static const CHARGEREWARD_MC:int = 115;
      
      public static const CHARGEREWARD_ROUND_MC:int = 116;
      
      public static const WU_DAO_MC:int = 117;
      
      public static const SINGLE_CHARGE_MC:int = 118;
      
      public static const SINGLE_CHARGE_ROUND_MC:int = 119;
      
      public static const CHRISTMAS2014_MC:int = 120;
      
      public static const COLLCET_ZHANGLIAO_MC:int = 121;
      
      public static const BOOK_APPOINT_MC:int = 122;
      
      public static const BOOK_APPOINT_ROUND_MC:int = 123;
      
      public static const TELPHONE_REWARD_MC:int = 124;
      
      public static const TELPHONE_REWARD_ROUND_MC:int = 125;
      
      public static const THIRTEEN_HOURS_MC:int = 126;
      
      public static const TAOBAO_PLAN_MC:int = 127;
      
      public static const HOT_BLOOD_MC:int = 128;
      
      public static const TaoYuan_FuLi_MC:int = 129;
      
      public static const TaoYuan_FuLi_ROUND_MC:int = 130;
      
      public static const SEVEN_SIGN_MC:int = 131;
      
      public static const SEVEN_SIGN_ROUND_MC:int = 132;
      
      public static const ADVENTURE_CONTRACT_MC:int = 133;
      
      public static const ADVENTURE_CONTRACT_ROUND_MC:int = 134;
      
      public static const CHANG_CHENG_MC:int = 135;
      
      public static const CHANG_CHENG_ROUND_MC:int = 136;
      
      public static const MOON_REUNION_MC:int = 137;
      
      public static const MOON_REUNION_ROUND_MC:int = 138;
      
      public static const MI_ZANG_MC:int = 139;
      
      public static const FIVE_YEAR_OORDER_MC:int = 140;
      
      public static const FIVE_YEAR_OORDER_ROUND_MC:int = 141;
      
      public static const FIRE_WORK_MC:int = 142;
      
      public static const FIRE_WORK_ROUND_MC:int = 143;
      
      public static const DRAW_LOTS_MC:int = 144;
      
      public static const DRAW_LOTS_ROUND_MC:int = 145;
      
      public static const DESPERATE_PASS_MC:int = 146;
      
      public static const DESPERATE_PASS_ROUND_MC:int = 147;
      
      public static const NEW_YEAR_MC:int = 148;
      
      public static const NEW_YEAR_ROUND_MC:int = 149;
      
      public static const LANTERN_FESTIVAL_MC:int = 150;
      
      public static const LANTERN_FESTIVAL_ROUND_MC:int = 151;
      
      public static const CHARGE_GIFT_MC:int = 152;
      
      public static const CHARGE_GIFT_ROUND_MC:int = 153;
      
      public static const FULI_CENTER_MC:int = 154;
      
      public static const FULI_CENTER_ROUND_MC:int = 155;
      
      public static const CHIBI_MC:int = 156;
      
      public static const CHIBI_ROUND_MC:int = 157;
      
      public static const WILD_HUNTER_MC:int = 158;
      
      public static const WILD_HUNTER_ROUND_MC:int = 159;
      
      public static const PLATFORM_COMMANDER_MC:int = 160;
      
      public static const PLATFORM_COMMANDER_ROUND_MC:int = 161;
      
      public static const LABORGLORY_MC:int = 162;
      
      public static const CHAOS_DEMON_MC:int = 163;
      
      public static const CHAOS_DEMON_ROUND_MC:int = 164;
      
      public static const QIHUN_PASS_MC:int = 165;
      
      public static const QIHUN_PASS_ROUND_MC:int = 166;
      
      public static var openActivityArr:Array;
      
      public static const openRedArr:Array = [100];
      
      private var btnName:Array = [];
      
      private var btnQuickyName:Array = [];
      
      private var btnOpenList:Array = [];
      
      private var btnStaticShowIndexArray:Array;
      
      private var rightEdge:int = 1000;
      
      public var openTraveler:Boolean = false;
      
      public var openSpringBonus:Boolean = false;
      
      private var btnStaticQuickyShowIndexArray:Array;
      
      private var m_otherMc:Array;
      
      private var buttonArray:Array;
      
      private var buttonQuickyArray:Array;
      
      private var hasButton:Array;
      
      private var hasQuickyButton:Array;
      
      private var m_btnArr:Array = [];
      
      private var m_btnQuicklyArr:Array = [];
      
      private var m_mcButtonHide:MovieClip;
      
      private var m_btnButtonShow:SimpleButton;
      
      private var m_btnButtonHide:SimpleButton;
      
      private var m_mcQuicklyButtonHide:MovieClip;
      
      private var m_btnQuicklyButtonShow:SimpleButton;
      
      private var m_btnQuicklyButtonHide:SimpleButton;
      
      private var _list:Array;
      
      private var g_ativityArr:Array;
      
      private var m_showButton:MovieClip;
      
      private var m_showQuickyBtn:MovieClip;
      
      private var quickyButtonState:Boolean = false;
      
      public function TopButtonControl()
      {
         super();
         if(g_instance)
         {
            throw Error("TopButtonControl 是单例");
         }
         init();
         Global.g_LocalEvents.addEventListener("TIME_CHANGE_DEBUG",onTimeChange);
         Global.g_LocalEvents.addEventListener("SOUL_LEVEL_CHANGED",onSoulLevelUp);
      }
      
      public static function getInstance() : TopButtonControl
      {
         if(!g_instance)
         {
            g_instance = new TopButtonControl();
         }
         return g_instance;
      }
      
      public function pushTopBtn() : void
      {
      }
      
      private function onSoulLevelUp(param1:LocalEvent) : void
      {
         if(!SoulWalkedControl.getInstance().showIcon && SoulWalkedControl.getInstance().planId == 1)
         {
            if(GameData.me.level >= 30)
            {
               TopButtonControl.getInstance().addDynamicBtn(70);
               SoulWalkedControl.getInstance().showIcon = true;
               SoulWalkedControl.getInstance().updateReadRedot();
            }
         }
      }
      
      private function onTimeChange(param1:LocalEvent) : void
      {
         init();
      }
      
      public function init() : void
      {
         btnStaticShowIndexArray = [];
         buttonArray = [];
         hasButton = [];
         btnStaticQuickyShowIndexArray = [];
         buttonQuickyArray = [];
         hasQuickyButton = [];
         m_otherMc = [];
         staticBtnInit();
      }
      
      private function initActBtn() : void
      {
         var _loc1_:* = null;
         var _loc11_:Object = null;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc4_:int = 0;
         btnStaticShowIndexArray = [27,10,59];
         btnStaticQuickyShowIndexArray = [1,2,3,4,5,6,7,8,9];
         var _loc2_:Object = Global.g_ResourcesManager.getResXMLObject("propActivityEvent");
         var _loc12_:int = DateManage.getInstance().getCheckedNowTime().time / 1000;
         if(LogOnData.serverTimes > 0)
         {
            _loc12_ = LogOnData.serverTimes;
         }
         openTraveler = false;
         openSpringBonus = false;
         _list = [];
         g_ativityArr = [];
         openActivityArr = [];
         for each(_loc11_ in _loc2_)
         {
            if(_loc11_ && !(_loc11_ is String))
            {
               _loc7_ = int(_loc11_["Id"]);
               _loc5_ = int(_loc11_["StartTime"]);
               _loc8_ = int(_loc11_["EndTime"]);
               _loc3_ = int(_loc11_["ShowMain"]);
               _loc6_ = int(_loc11_["LongTerm"]);
               _loc9_ = int(_loc11_["Sort"]);
               _loc10_ = int(_loc11_["ActId"]);
               g_ativityArr.push(_loc11_);
               if(_loc3_ == 1)
               {
                  if(_loc6_ == 1 || _loc12_ >= _loc5_ && _loc12_ < _loc8_)
                  {
                     if(_loc11_["Event"] == "TRAVELER")
                     {
                        openTraveler = true;
                     }
                     if(_loc11_["Event"] == "SPRING_BONUS")
                     {
                        openSpringBonus = true;
                     }
                     if(_loc11_["Event"] == "CRYSTAL_CARD")
                     {
                        MagicWeekActivityControl.getInstance().isOpen = 1;
                     }
                     _list.push([_loc7_,_loc9_]);
                     openActivityArr.push(_loc10_);
                  }
               }
            }
         }
         sortActivity();
         _loc4_ = 0;
         while(_loc4_ < _list.length)
         {
            if(_list[_loc4_][1] != 0)
            {
               btnStaticShowIndexArray.push(_list[_loc4_][0]);
            }
            _loc4_++;
         }
         btnStaticShowIndexArray = btnStaticShowIndexArray.concat([88,89,70,22,81,21,69,63,73,77,78,79,80,82,83,85,1063,54]);
      }
      
      public function sortActivity() : void
      {
         this._list.sort(compareTask);
      }
      
      public function getActitiyDataByActId(param1:int) : Object
      {
         if(!g_ativityArr)
         {
            initActBtn();
         }
         for each(var _loc2_:Object in g_ativityArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               if(param1 == int(_loc2_["ActId"]))
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getActitiyDataByEvent(param1:String) : Object
      {
         if(!g_ativityArr)
         {
            initActBtn();
         }
         for each(var _loc2_:Object in g_ativityArr)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               if(param1 == String(_loc2_["Event"]))
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function compareTask(param1:Array, param2:Array) : int
      {
         return int(param1[1]) - int(param2[1]);
      }
      
      private function staticBtnInit() : void
      {
         addButtonShow();
         if(!GameData.g_isClassicMode)
         {
            addQuicklyBtnShow();
         }
         initActBtn();
         btnNameInit();
         btnShowInit();
         btnQuickyShowInit();
         btnListenerInit();
         removeDynamicButton(41);
         removeDynamicButton(60);
         removeDynamicButton(63);
         removeDynamicButton(69);
         removeDynamicButton(73);
         removeDynamicButton(77);
         removeDynamicButton(78);
      }
      
      private function addButtonShow() : void
      {
         if(m_showButton)
         {
            return;
         }
         m_showButton = Global.g_ResourcesManager.getResForDisObj("Fla_ButtonHide_Mc") as MovieClip;
         if(GameData.g_isClassicMode)
         {
            m_showButton.x = 465;
         }
         else
         {
            m_showButton.x = 330;
         }
         m_showButton.y = 18;
         this.addChild(m_showButton);
         this.m_mcButtonHide = m_showButton["fla_mcHideBg"];
         this.m_mcButtonHide.mouseChildren = false;
         this.m_mcButtonHide.mouseEnabled = false;
         this.m_btnButtonHide = m_showButton["fla_btnHide"];
         this.m_btnButtonShow = m_showButton["fla_btnShow"];
         this.m_btnButtonShow.visible = false;
         m_btnButtonHide.addEventListener("click",onButtonHide);
         m_btnButtonShow.addEventListener("click",onButtonShow);
      }
      
      private function addQuicklyBtnShow() : void
      {
         if(m_showQuickyBtn)
         {
            return;
         }
         m_showQuickyBtn = Global.g_ResourcesManager.getResForDisObj("Fla_ButtonHideOfQuicky_Mc") as MovieClip;
         if(GameData.g_isClassicMode)
         {
            m_showQuickyBtn.visible = false;
            m_showQuickyBtn.x = 934;
            m_showQuickyBtn.y = 137;
         }
         else
         {
            m_showQuickyBtn.visible = true;
            m_showQuickyBtn.x = -70;
            m_showQuickyBtn.y = 210;
         }
         this.addChild(m_showQuickyBtn);
         this.m_mcQuicklyButtonHide = m_showQuickyBtn["fla_mcQuickyHideBg"];
         this.m_mcQuicklyButtonHide.visible = false;
         this.m_mcQuicklyButtonHide.mouseChildren = false;
         this.m_mcQuicklyButtonHide.mouseEnabled = false;
         this.m_btnQuicklyButtonHide = m_showQuickyBtn["fla_btnQuickyHide"];
         this.m_btnQuicklyButtonShow = m_showQuickyBtn["fla_btnQuickyShow"];
         this.m_btnQuicklyButtonHide.visible = false;
         this.m_btnQuicklyButtonShow.visible = true;
         m_btnQuicklyButtonHide.addEventListener("click",onQuickyButtonHide);
         m_btnQuicklyButtonShow.addEventListener("click",onQuickyButtonShow);
      }
      
      public function onButtonHide(param1:MouseEvent) : void
      {
         showButtonHandler(false);
         TweenUtil.tweenTo(this.m_btnButtonHide,0.5,{"alpha":0});
         TweenUtil.tweenTo(this.m_mcButtonHide,0.5,{
            "alpha":0,
            "onComplete":onButtonHideComplete
         });
      }
      
      private function onButtonShow(param1:MouseEvent) : void
      {
         showButtonHandler(true);
         this.m_btnButtonShow.visible = false;
         TweenUtil.tweenTo(this.m_btnButtonHide,0.5,{"alpha":1});
         TweenUtil.tweenTo(this.m_mcButtonHide,0.5,{"alpha":1});
      }
      
      public function onQuickyButtonHide(param1:MouseEvent) : void
      {
         showQuickyButtonHandler(false);
         this.m_mcQuicklyButtonHide.visible = false;
         this.m_btnQuicklyButtonHide.visible = false;
         this.quickyButtonState = false;
         TweenUtil.tweenTo(this.m_btnQuicklyButtonHide,0.5,{"alpha":0});
         TweenUtil.tweenTo(this.m_mcQuicklyButtonHide,0.5,{
            "alpha":0,
            "onComplete":onQuickyButtonHideComplete
         });
      }
      
      private function onQuickyButtonShow(param1:MouseEvent) : void
      {
         this.quickyButtonState = !this.quickyButtonState;
         if(this.quickyButtonState)
         {
            showQuickyButtonHandler(true);
            this.m_mcQuicklyButtonHide.visible = true;
            this.m_btnQuicklyButtonHide.visible = true;
            TweenUtil.tweenTo(this.m_btnQuicklyButtonHide,0.5,{"alpha":1});
            TweenUtil.tweenTo(this.m_mcQuicklyButtonHide,0.5,{"alpha":1});
         }
         else
         {
            showQuickyButtonHandler(false);
            this.m_mcQuicklyButtonHide.visible = false;
            this.m_btnQuicklyButtonHide.visible = false;
            TweenUtil.tweenTo(this.m_btnQuicklyButtonHide,0.5,{"alpha":0});
            TweenUtil.tweenTo(this.m_mcQuicklyButtonHide,0.5,{
               "alpha":0,
               "onComplete":onQuickyButtonHideComplete
            });
         }
         this.m_btnQuicklyButtonShow.visible = true;
      }
      
      private function showButtonHandler(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         var _loc5_:DisplayObject = null;
         var _loc3_:MovieClip = null;
         var _loc4_:int = 1;
         if(!param1)
         {
            _loc4_ = 0;
         }
         for each(_loc2_ in btnStaticShowIndexArray)
         {
            if(!(buttonArray[_loc2_] == null || hasButton[_loc2_] == false))
            {
               switch(_loc2_)
               {
                  case 22:
                  case 81:
                  case 82:
                  case 83:
                  case 85:
                     break;
                  default:
                     TweenUtil.tweenTo(buttonArray[_loc2_],0.5,{"alpha":_loc4_});
                     _loc5_ = buttonArray[_loc2_];
                     if(_loc5_ is SimpleButton)
                     {
                        (_loc5_ as SimpleButton).mouseEnabled = param1;
                     }
                     else
                     {
                        (_loc5_ as MovieClip).mouseEnabled = param1;
                        (_loc5_ as MovieClip).mouseChildren = param1;
                     }
                     _loc5_.visible = param1;
               }
            }
         }
         for each(_loc3_ in this.m_otherMc)
         {
            if(_loc3_ != null)
            {
               TweenUtil.tweenTo(_loc3_,0.5,{"alpha":_loc4_});
               _loc3_.mouseEnabled = param1;
               _loc3_.mouseChildren = param1;
            }
         }
      }
      
      private function showQuickyButtonHandler(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         var _loc4_:DisplayObject = null;
         var _loc3_:int = 1;
         if(!param1)
         {
            _loc3_ = 0;
         }
         for each(_loc2_ in btnStaticQuickyShowIndexArray)
         {
            if(!(buttonQuickyArray[_loc2_] == null || hasQuickyButton[_loc2_] == false))
            {
               var _loc5_:int = _loc2_;
               TweenUtil.tweenTo(buttonQuickyArray[_loc2_],0.5,{"alpha":_loc3_});
               _loc4_ = buttonQuickyArray[_loc2_];
               if(_loc4_ is SimpleButton)
               {
                  (_loc4_ as SimpleButton).mouseEnabled = param1;
               }
               else
               {
                  (_loc4_ as MovieClip).mouseEnabled = param1;
                  (_loc4_ as MovieClip).mouseChildren = param1;
               }
               _loc4_.visible = param1;
               _loc4_.addEventListener("click",onQuickyhBtnClick);
            }
         }
      }
      
      private function onButtonHideComplete(param1:*) : void
      {
         this.m_btnButtonShow.visible = true;
      }
      
      private function onQuickyButtonHideComplete(param1:*) : void
      {
         this.m_btnQuicklyButtonShow.visible = true;
      }
      
      private function btnNameInit() : void
      {
         btnName[4] = "SJ_TopNewsPaper_Btn";
         btnName[10] = "Fla_TopCatchCat_Btn";
         btnName[12] = "SJ_TopAchievement_Btn";
         btnName[1006] = "SJ_TopLatestActivity_BtnNew";
         btnName[21] = "SJ_TopFirstCharge_Btn";
         btnName[22] = "SJ_TopNation_Invest";
         btnName[1012] = "SJ_ChuoChuoWo_Btn";
         btnName[26] = "SJ_TopKillGhost_Btn";
         btnName[27] = "SJ_TopTigerMachine_Btn";
         btnName[1005] = "SJ_TopBLSUpgrade_Btn";
         btnName[29] = "SJ_TopAutumn2013_Btn";
         btnName[30] = "SJ_TopHunter_Btn";
         btnName[31] = "SJ_TopSpiritFestival_Btn";
         btnName[32] = "SJ_TopDinasoull_Btn";
         btnName[33] = "SJ_ChrismastTree_Btn";
         btnName[35] = "SJ_GPReward_Btn";
         btnName[36] = "SJ_Zongzi_Btn";
         btnName[37] = "SJ_TopPlantTree_Btn";
         btnName[38] = "SJ_ZhuJian_btn";
         btnName[39] = "Fla_Fool_Btn";
         btnName[40] = "SJ_TopCatchAGhost_Btn";
         btnName[43] = "SJ_TopTaoyuan72_Btn";
         btnName[41] = "SJ_TopTaoyuan72_Btn";
         btnName[1030] = "SJ_TopAwake_Btn";
         btnName[60] = "SJ_TopOldPlayer_Btn";
         btnName[1007] = "SJ_Fashion_Btn";
         btnName[1002] = "SJ_GPActivity_Btn";
         btnName[47] = "SJ_TopTaoyuan72_Btn";
         btnName[1014] = "SJ_FoodTemptation_Btn";
         btnName[49] = "SJ_QuesGold_Btn";
         btnName[50] = "SJ_TopChristmas2014_Btn";
         btnName[51] = "SJ_Xuejing_Btn";
         btnName[1061] = "SJ_CandyActivity_Btn";
         btnName[1008] = "SJ_TopYuandan_Btn";
         btnName[54] = "SJ_SportGame_Btn";
         btnName[1013] = "SJ_TopRenxing_Btn";
         btnName[56] = "SJ_TopNewSuit_Btn";
         btnName[1003] = "SJ_Zongzi_Btn";
         btnName[1004] = "SJ_SecretShop_Btn";
         btnName[59] = "SJ_AchieveTask_Btn";
         btnName[8] = "SJ_AchieveTask_Btn";
         btnName[61] = "SJ_ReDian_Btn";
         btnName[1019] = "SJ_Traveler_Btn";
         btnName[1009] = "SJ_TopLatestActivity_BtnNew";
         btnName[1011] = "SJ_NanManCelebration_Btn";
         btnName[1010] = "SJ_Anniversary_Btn";
         btnName[63] = "SJ_TopPKRace_Btn";
         btnName[1031] = "SJ_ScrapeSoul_Btn";
         btnName[68] = "SJ_ExpedTree_Btn";
         btnName[64] = "SJ_EXPBuff_Btn";
         btnName[1001] = "SJ_CaoCaoMa_Btn";
         btnName[1015] = "SJ_OrderDiscount_Btn";
         btnName[69] = "SJ_WeekCharge_Btn";
         btnName[70] = "SJ_WalkedSoul_Btn";
         btnName[1016] = "SJ_FlipCard_Btn";
         btnName[1017] = "SJ_StarImage_Btn";
         btnName[1035] = "SJ_HalloWmas_Btn";
         btnName[1027] = "SJ_Shoot_Btn";
         btnName[1039] = "SJ_DestinyTrial_Btn";
         btnName[1018] = "SJ_MatchingGame_Btn";
         btnName[1051] = "SJ_HellSevenGod_Btn";
         btnName[73] = "SJ_SolatermGiftBag_Btn";
         btnName[1021] = "SJ_FixGun_Btn";
         btnName[1022] = "SJ_Xiayi_Btn";
         btnName[1023] = "SJ_FixGun_Btn";
         btnName[1024] = "SJ_oldItemExchange_Btn";
         btnName[1025] = "SJ_FixGun_Btn";
         btnName[1045] = "SJ_ExpedTree_Btn";
         btnName[1046] = "SJ_MagicWeekCard_Btn";
         btnName[1026] = "SJ_TopLatestActivity_BtnNew";
         btnName[75] = "SJ_ExchangMobile_Btn";
         btnName[1049] = "SJ_InviteFriends_Button";
         btnName[76] = "SJ_TopBeastRace_Btn";
         btnName[1028] = "SJ_FixGun_Btn";
         btnName[1029] = "SJ_FoodTemptation_Btn";
         btnName[77] = "SJ_TopZhanGui_Btn";
         btnName[1032] = "SJ_HalloWmas_Btn";
         btnName[1033] = "SJ_SoulStagePay_Btn";
         btnName[1034] = "SJ_FixGun_Btn";
         btnName[1036] = "SJ_Skin_Activity";
         btnName[1037] = "SJ_BeastActivity_Btn";
         btnName[1038] = "SJ_WeaponLotter_Btn";
         btnName[1040] = "SJ_GhostPractice_Btn";
         btnName[1041] = "SJ_PlantTree_Btn";
         btnName[78] = "SJ_BonFire_Btn";
         btnName[1042] = "SJ_FuBaoPoster_Btn";
         btnName[1044] = "SJ_FuBaoPoster_Btn";
         btnName[1043] = "SJ_Training_Btn";
         btnName[79] = "SJ_Auction_Btn";
         btnName[80] = "SJ_FairRace_Btn";
         btnName[1048] = "SJ_SoulBack_Btn";
         btnName[81] = "SJ_BecomeStronger_Btn";
         btnName[1050] = "SJ_RedPacket_Btn";
         btnName[1052] = "SJ_ArenaVote_Btn";
         btnName[82] = "SJ_NewPalyerSave_Btn";
         btnName[83] = "SJ_WeekActivity_Limit_Btn";
         btnName[85] = "SJ_VeteranReturn_Btn";
         btnName[84] = "SJ_QuicklyEnter_Btn";
         btnName[86] = "SJ_BOOKAPPOINT_Btn";
         btnQuickyName[1] = "SJ_ShiLian_Btn";
         btnQuickyName[2] = "SJ_XiaoChang_Btn";
         btnQuickyName[3] = "SJ_ZhanHun_Btn";
         btnQuickyName[4] = "SJ_LieHun_Btn";
         btnQuickyName[5] = "SJ_ChengChi_Btn";
         btnQuickyName[6] = "SJ_Activity_Btn";
         btnQuickyName[7] = "SJ_TiandiBaoJian_Btn";
         btnQuickyName[8] = "SJ_XuanMingGu_Btn";
         btnQuickyName[9] = "SJ_YuanHang_Btn";
         btnName[1054] = "SJ_OrbmentStone_Btn";
         btnName[1055] = "SJ_HiddenTreaasure_Btn";
         btnName[1056] = "SJ_AstrologyMystery_Btn";
         btnName[1057] = "SJ_TreasureCat_Btn";
         btnName[1058] = "SJ_ChargeReward_Btn";
         btnName[1059] = "SJ_WuDao_Btn";
         btnName[1060] = "SJ_SINGLE_CHARGE_Btn";
         btnName[1062] = "SJ_COLLCET_ZHANGLIAO_Btn";
         btnName[1063] = "SJ_TelPhoneReward_Btn";
         btnName[1064] = "SJ_ThirteenHours_Btn";
         btnName[1065] = "SJ_TaoBaoPlan_Btn";
         btnName[87] = "SJ_HotBloodFight_Btn";
         btnName[88] = "SJ_TaoYuanFuLi_Btn";
         btnName[1067] = "SJ_SEVEN_SIGN_Btn";
         btnName[89] = "SJ_AdventureContrract_Btn";
         btnName[90] = "SJ_QiHunPass_Btn";
         btnName[1068] = "SJ_ChangCheng_Btn";
         btnName[1069] = "SJ_MoonReunion_Btn";
         btnName[1070] = "SJ_MiZang_Btn";
         btnName[1071] = "SJ_Five_Year_Btn";
         btnName[1072] = "SJ_Fire_Work_Btn";
         btnName[1075] = "SJ_DRAW_LOTS_Btn";
         btnName[1077] = "SJ_DesperatePass_Btn";
         btnName[1078] = "SJ_NewYear2026_Btn";
         btnName[1079] = "SJ_XiLeYuanXiao_Btn";
         btnName[1080] = "SJ_NewYearCharge_Btn";
         btnName[1081] = "SJ_GuardianHeart_Btn";
         btnName[1082] = "SJ_SportChiBi_Btn";
         btnName[1073] = "SJ_Wild_Hunter_Btn";
         btnName[1083] = "SJ_YunTai_Btn";
         btnName[1084] = "SJ_Chaos_Demon_Btn";
      }
      
      private function btnShowInit() : void
      {
         var _loc1_:int = new int();
         for each(_loc1_ in btnStaticShowIndexArray)
         {
            if(_loc1_ != 41)
            {
               buttonArray[_loc1_] = Global.g_ResourcesManager.getResForDisObj(btnName[_loc1_]) as DisplayObject;
               this.addStaticButton(_loc1_);
            }
         }
         resetBtnPos();
         initspecial();
      }
      
      private function btnQuickyShowInit() : void
      {
         var _loc1_:int = new int();
         for each(_loc1_ in btnStaticQuickyShowIndexArray)
         {
            buttonQuickyArray[_loc1_] = Global.g_ResourcesManager.getResForDisObj(btnQuickyName[_loc1_]) as DisplayObject;
            this.addQuickyStaticButton(_loc1_);
         }
         showQuickyButtonHandler(false);
         resetQuickyBtnPos();
      }
      
      private function onLevelChanged(param1:LocalEvent) : void
      {
         if(GameData.me.maxSoulLevel >= 30)
         {
            Global.g_LocalEvents.removeEventListener("MAX_SOUL_LEVEL_CHANGE",onLevelChanged);
            this.addDynamicBtn(1006);
            initspecial();
         }
      }
      
      public function getButton(param1:int) : DisplayObject
      {
         return buttonArray[param1];
      }
      
      private function resetQuickyBtnPos() : void
      {
         var _loc1_:int = 0;
         var _loc6_:int = 1000;
         if(!GameData.g_isClassicMode)
         {
            _loc6_ = 862;
         }
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = 5;
         var _loc5_:int = 1;
         var _loc8_:Array = [270,330];
         _loc6_ -= 800;
         for each(_loc1_ in btnStaticQuickyShowIndexArray)
         {
            switch(_loc1_ - 1)
            {
               case 0:
                  if(!GameData.g_isClassicMode)
                  {
                     buttonQuickyArray[_loc1_].x = _loc6_;
                     buttonQuickyArray[_loc1_].y = _loc8_[0];
                  }
                  break;
               case 1:
                  if(!GameData.g_isClassicMode)
                  {
                     buttonQuickyArray[_loc1_].x = _loc6_ + 60;
                     buttonQuickyArray[_loc1_].y = _loc8_[0];
                  }
                  break;
               case 2:
                  if(!GameData.g_isClassicMode)
                  {
                     buttonQuickyArray[_loc1_].x = _loc6_ + 120;
                     buttonQuickyArray[_loc1_].y = _loc8_[0];
                  }
                  break;
               case 3:
                  if(!GameData.g_isClassicMode)
                  {
                     buttonQuickyArray[_loc1_].x = _loc6_ + 180;
                     buttonQuickyArray[_loc1_].y = _loc8_[0];
                  }
                  break;
               case 4:
                  if(!GameData.g_isClassicMode)
                  {
                     buttonQuickyArray[_loc1_].x = _loc6_ + 240;
                     buttonQuickyArray[_loc1_].y = _loc8_[0];
                  }
                  break;
               case 5:
                  if(!GameData.g_isClassicMode)
                  {
                     buttonQuickyArray[_loc1_].x = _loc6_;
                     buttonQuickyArray[_loc1_].y = _loc8_[1];
                  }
                  break;
               case 6:
                  if(!GameData.g_isClassicMode)
                  {
                     buttonQuickyArray[_loc1_].x = _loc6_ + 60;
                     buttonQuickyArray[_loc1_].y = _loc8_[1];
                  }
                  break;
               case 7:
                  if(!GameData.g_isClassicMode)
                  {
                     buttonQuickyArray[_loc1_].x = _loc6_ + 120;
                     buttonQuickyArray[_loc1_].y = _loc8_[1];
                  }
                  break;
               case 8:
                  if(!GameData.g_isClassicMode)
                  {
                     buttonQuickyArray[_loc1_].x = _loc6_ + 180;
                     buttonQuickyArray[_loc1_].y = _loc8_[1];
                  }
            }
         }
      }
      
      private function resetBtnPos() : void
      {
         var _loc1_:int = 0;
         var _loc6_:int = 1000;
         if(!GameData.g_isClassicMode)
         {
            _loc6_ = 862;
         }
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = 8;
         var _loc5_:int = 1;
         var _loc8_:Array = [0,5,70,135];
         for each(_loc1_ in btnStaticShowIndexArray)
         {
            if(!(buttonArray[_loc1_] == null || hasButton[_loc1_] == false))
            {
               _loc4_++;
            }
         }
         for each(_loc1_ in btnStaticShowIndexArray)
         {
            if(!(buttonArray[_loc1_] == null || hasButton[_loc1_] == false))
            {
               if(GameData.g_isClassicMode)
               {
                  if(_loc4_ > 13)
                  {
                     buttonArray[_loc1_].x = 285;
                     buttonArray[_loc1_].y = 60;
                  }
                  else
                  {
                     buttonArray[_loc1_].x = 285;
                     buttonArray[_loc1_].y = 1;
                  }
               }
               else
               {
                  buttonArray[_loc1_].x = -10;
                  buttonArray[_loc1_].y = 140;
               }
               switch(_loc1_)
               {
                  case 22:
                     if(GameData.g_isClassicMode)
                     {
                        buttonArray[_loc1_].x = 286;
                        buttonArray[_loc1_].y = 1;
                     }
                     else
                     {
                        buttonArray[_loc1_].x = -5;
                        buttonArray[_loc1_].y = 135;
                     }
                     break;
                  case 81:
                     if(GameData.g_isClassicMode)
                     {
                        buttonArray[_loc1_].x = 358;
                        buttonArray[_loc1_].y = 6;
                     }
                     else
                     {
                        buttonArray[_loc1_].x = 65;
                        buttonArray[_loc1_].y = 140;
                     }
                     break;
                  case 82:
                     if(GameData.g_isClassicMode)
                     {
                        buttonArray[_loc1_].x = 358;
                        buttonArray[_loc1_].y = 70;
                     }
                     else
                     {
                        buttonArray[_loc1_].x = 65;
                        buttonArray[_loc1_].y = 204;
                     }
                     break;
                  case 83:
                     if(GameData.g_isClassicMode)
                     {
                        buttonArray[_loc1_].x = 294;
                        buttonArray[_loc1_].y = 70;
                     }
                     else
                     {
                        buttonArray[_loc1_].x = 3;
                        buttonArray[_loc1_].y = 204;
                     }
                     break;
                  case 85:
                     if(GameData.g_isClassicMode)
                     {
                        buttonArray[_loc1_].x = 358;
                        buttonArray[_loc1_].y = 70;
                     }
                     else
                     {
                        buttonArray[_loc1_].x = 65;
                        buttonArray[_loc1_].y = 204;
                     }
                     break;
                  case 86:
                     break;
                  case 77:
                     buttonArray[_loc1_].x = 70;
                     buttonArray[_loc1_].y = 138;
                     break;
                  default:
                     _loc6_ -= 63;
                     buttonArray[_loc1_].x = _loc6_;
                     buttonArray[_loc1_].y = _loc8_[_loc5_];
                     if(++_loc7_ >= _loc2_)
                     {
                        _loc5_++;
                        _loc7_ = 0;
                        if(!GameData.g_isClassicMode)
                        {
                           _loc6_ = 862;
                        }
                        else
                        {
                           _loc6_ = 1000;
                        }
                     }
               }
               checkSpecialPosition(_loc1_);
               checkSpecialPosition(_loc1_);
            }
         }
      }
      
      private function resetBtnPosOld(param1:int) : void
      {
         switch(param1 - 21)
         {
            case 0:
               rightEdge -= 70;
               buttonArray[param1].x = rightEdge - 25;
               buttonArray[param1].y = -13;
               break;
            case 1:
               buttonArray[param1].x = 335;
               buttonArray[param1].y = 40;
               break;
            default:
               if(buttonArray[param1] is SimpleButton)
               {
                  rightEdge = rightEdge - 10 - (buttonArray[param1] as SimpleButton).upState.width;
                  buttonArray[param1].x = rightEdge;
                  buttonArray[param1].y = 62 - (buttonArray[param1] as SimpleButton).height;
                  break;
               }
               rightEdge = rightEdge - 10 - (buttonArray[param1] as DisplayObject).width;
               buttonArray[param1].x = rightEdge;
               buttonArray[param1].y = 62 - (buttonArray[param1] as DisplayObject).height;
         }
         checkSpecialPosition(param1);
      }
      
      private function btnListenerInit() : void
      {
         var _loc2_:DisplayObject = null;
         var _loc1_:int = new int();
         for each(_loc1_ in btnStaticShowIndexArray)
         {
            if(buttonArray[_loc1_] != null)
            {
               _loc2_ = buttonArray[_loc1_];
               _loc2_.addEventListener("click",onTopBtnClick);
            }
         }
      }
      
      private function doWhenQuickyBtnIndex(param1:int) : void
      {
         switch(param1 - 1)
         {
            case 0:
               PracticeTowerControl.getInstance().openPanel();
               break;
            case 1:
               RoomControl.getInstance().openAllPkRoomListPanel();
               break;
            case 2:
               ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
               break;
            case 3:
               net.protocol.godSelected.Send.requestWeaponGhostSearchData();
               ModuleManager.getInstance().openOrClosePanel(StaticModule.name_SoulPalace);
               break;
            case 4:
               KingdomModule.getInstance().openPanel();
               break;
            case 5:
               SportGameThirdControl.getInstance().openPanel(5);
               break;
            case 6:
               WorldTreasureControl.getInstance().openPanel();
               break;
            case 7:
               BeastWorldControl.getInstance().openPanel();
               break;
            case 8:
               AdventureMapContorl.getInstance().openOrClosePanel();
         }
      }
      
      private function doWhenBtnIndex(param1:int) : void
      {
         var _loc2_:SoulSlotData = null;
         var _loc4_:String = null;
         var _loc3_:PromptMsgCanCallBack = null;
         switch(param1)
         {
            case 1061:
               Christmas2014PanelControl.getInstance().show();
               break;
            case 10:
               CatchCatModule.getInstance().openPanel();
               break;
            case 1052:
               AreaVoteControll.instance.onOpenPanel();
               break;
            case 59:
               AchieveControl.getInstance().openPanel();
               break;
            case 1054:
               OrbmentStoneControl.getInstance().openPanel();
               break;
            case 1055:
               HiddenTreasureControl.getInstance().openPanel();
               break;
            case 1056:
               HoroscopeControl.getInstance().openPanel();
               break;
            case 1057:
               TreasureCatControl.getInstance().openPanel();
               break;
            case 1059:
               WuDaoControl.getInstance().openPanel();
               break;
            case 87:
               HotBloodFightControl.getInstance().openPanel();
               break;
            case 88:
               TaoYuanFuLiControl.getInstance().openPanel();
               break;
            case 89:
               AdventureContractControl.getInstance().openPanel();
               break;
            case 90:
               QiHunPassControl.getInstance().openPanel();
               break;
            case 1004:
               SecretShopControl.getInstance().openMainPanel();
               break;
            case 1050:
               RedPacketControl.getInstance().openRedPacketMainPanel();
               break;
            case 81:
               BecomeStrongerControl.getInstance().openPanel();
               break;
            case 82:
               NewPlayerSaveControl.getInstance().openPanel();
               break;
            case 83:
               WeekActivityLimitControl.getInstance().openPanel();
               break;
            case 85:
               VeteranReturnControl.getInstance().checkOpenPanel();
               break;
            case 86:
               BookAppointPanelControl.getInstance().openPanel();
               break;
            case 22:
               NationInvestControl.getInstance().autoChooseToOpen();
               break;
            case 12:
               AchieveControl.getInstance().openPanel();
               break;
            case 1006:
               CatchAGhostControl.getInstance().openBombPanel();
               break;
            case 8:
               SpringSoulBackModule.getInstance().openPanel();
               break;
            case 1048:
               SpringSoulBackModule.getInstance().openPanel();
               break;
            case 1012:
               ChuoChuoWoModule.getInstance().openPanel();
               break;
            case 26:
               break;
            case 1005:
               SoulLevelRewardModule.getInstance().openPanel();
               break;
            case 29:
               break;
            case 30:
               GhostInvasionControl.getInstance().openPostPaper();
               break;
            case 31:
            case 33:
               break;
            case 36:
               SpringSignInControl.instance.onOpenSpringSignInPanel();
               break;
            case 37:
               PlantTreeControll.instance.openTreePanel();
               break;
            case 38:
               DinasolControl.instance.openZhuJianPost();
               break;
            case 39:
               break;
            case 40:
               CatchAGhostControl.getInstance().openPanel();
               break;
            case 41:
               FreshMan72Control.getInstance().openPanel();
               break;
            case 1030:
               AwakeControll.instance.onOpenAwakePanel();
               break;
            case 43:
               break;
            case 63:
               PKRaceControl.getInstance().openPKRacePanel(2);
               break;
            case 76:
               BeastRaceControl.getInstance().openBeastRacePanel();
               break;
            case 80:
               FairRaceControl.getInstance().openPanel();
               break;
            case 79:
               AuctionControl.getInstance().openPanel();
               break;
            case 1019:
               TravelerActivity.getInstance().show();
               break;
            case 61:
               HotActivityController.instance.onOpenPanel();
               break;
            case 70:
               SoulWalkedControl.getInstance().openPlan();
               break;
            case 44:
               KongmingLaternControl.getInstance().openKongmingLaternPage();
               break;
            case 60:
               OldPlayerBackControl.getInstance().justOpenPanel();
               break;
            case 35:
               break;
            case 1007:
               MallFashionActivityControl.getInstance().openActivityPanel1();
               break;
            case 1002:
               GPActivity20140919Control.getInstance().openGPActivityPanel();
               break;
            case 47:
               PumpkinCityModule.getInstance().openCityPanel();
               break;
            case 1014:
               DessertIslandControl.getInstance().openPanel();
               break;
            case 49:
               LiuShanQuestionModule.getInstance().openPanel();
               break;
            case 50:
               YechaControl.getInstance().showFuncPanel(2);
               break;
            case 51:
               WeddingSnowControl.getInstance().openPanel(1);
               break;
            case 1008:
               SecretTreasureControl.getInstance().openPanel();
               break;
            case 54:
               SportGameThirdControl.getInstance().openPanel(1);
               SportSend.requestRank();
               break;
            case 1003:
               MieMieYearControl.getInstance().openPanelQiandao();
               break;
            case 1013:
               SportGameThirdControl.getInstance().openPanel(6);
               break;
            case 56:
               break;
            case 1009:
               ZhouYuActivityControl.getInstance().openPanel();
               break;
            case 1064:
               ThirteenHoursControl.getInstance().openPanel();
               break;
            case 1065:
               TaoBaoPlanControl.getInstance().openPanel();
               break;
            case 1067:
               SevenDayControl.getInstance().openPanel();
               break;
            case 1068:
               ChangChengControl.getInstance().openPanel();
               break;
            case 1069:
               MoonReunionControl.getInstance().openPanel();
               break;
            case 1070:
               MiZangControl.getInstance().openPanel();
               break;
            case 1071:
               BookAppointPanelControl.getInstance().openPanel();
               break;
            case 1072:
               FireWorkControl.getInstance().opneEnterPanel();
               break;
            case 1075:
               DrawLotsControl.getInstance().openPanel();
               break;
            case 1073:
               TheRevenantControl.getInstance().openPanel();
               break;
            case 1077:
               DesperatePassControl.getInstance().openPanel();
               break;
            case 1078:
               NewYear2026Control.getInstance().openPanel();
               break;
            case 1079:
               XiLeYuanXiaoControl.getInstance().openPanel();
               break;
            case 1080:
               NewYearChargeControl.getInstance().openPanel();
               break;
            case 1081:
               GuardianHeartControl.getInstance().openPanel();
               break;
            case 1082:
               SportGameThirdControl.getInstance().openChiBiPanel();
               break;
            case 1083:
               YunTaiControl.getInstance().openPanel();
               break;
            case 1084:
               ChaosDemoControl.getInstance().openPanel();
               break;
            case 1011:
               ChlidrenplayController.instance.onOpenPanle();
               break;
            case 1010:
               Anniversary2Controller.instance.openPanel();
               break;
            case 1031:
               LuckySoulControl.getInstance().openPanel();
               break;
            case 68:
               ExpedTreemanControl.getInatance().openPanelMainView();
               break;
            case 64:
               if(LoadingConf.g_isMobile)
               {
                  ConnectLog.getInstance().visible = !ConnectLog.getInstance().visible;
               }
               _loc2_ = SoulModel.getInstance().getSoul(GameData.me.slotID);
               if(_loc2_.ball.soulRebirth == 0)
               {
                  PromptControl.getInstance().autoDestroyText("洪荒之力过于强大，只有出战武魂是转生武魂才能领取哦");
                  return;
               }
               _loc4_ = "洪荒之力：提高转生武魂副本打怪获取的经验，效果持续30分钟，领取后即时生效！";
               _loc3_ = new PromptMsgCanCallBack(_loc4_,"提示",4);
               _loc3_.yesLabel = "领取";
               _loc3_.noLabel = "取消";
               _loc3_.yesCallBack = doGetExpBuff;
               PromptWindowControl.getInstance().prompt(_loc3_);
               break;
            case 1001:
               ChenGongController.instance.onOpenPanel();
               break;
            case 1015:
               SkinReserveControl.getInstance.openPanel();
               break;
            case 69:
               WeekRrchareControl.getInstance().openPanel();
               break;
            case 1016:
               NationDay20140928Control.getInstance().openPanel();
               break;
            case 1017:
               StarImageControl.getInstance().openPanel();
               break;
            case 1035:
               PumpkinCityModule.getInstance().openCityPanel();
               break;
            case 1027:
               ShootGameControl.getInstance().openPanel();
               break;
            case 1018:
               HellSeventGodControl.getInstance().openSoulPanel();
               break;
            case 1051:
               GoldWeaponRiseControl.getInstance().openPanel();
               break;
            case 1039:
               DestinyTrialControl.getInstance().openDestinyTrial();
               break;
            case 73:
               SolaTermGiftBagControl.getInstance().openPanel();
               break;
            case 1021:
               FixGunControl.getInstance().openPanel();
               break;
            case 1022:
               GeneralRankingControl.getInstance().openTwoPanel();
               break;
            case 1023:
               DriveYearBeastControl.getInstance().openPanel();
               break;
            case 1058:
               ChargeRewardControl.getInstance().openPanel();
               break;
            case 1060:
               signalChargeControl.getInstance().openPanel();
               break;
            case 1062:
               ZhenZhangLiaoControl.getInstance().openPanel();
               break;
            case 1063:
               TelPhoneRewardControl.getInstance().openPanel();
               break;
            case 1024:
               TurnWasteControl.getInstance().openPanel();
               break;
            case 1025:
               LingJuControl.getInstance().openPanel();
               break;
            case 1045:
               WeekActivityControl.getInstance().openPanel();
               break;
            case 1046:
               MagicWeekActivityControl.getInstance().openPanel();
               break;
            case 1026:
               break;
            case 75:
               ExChangeControl.getInstance().openMoilbePanel();
               break;
            case 1049:
               InviteFriendsControl.getInstance().openPanel();
               break;
            case 1028:
               QixiActivityControl.getInstance().openPanel();
               break;
            case 1029:
               DessertIslandControl.getInstance().openPanel();
               break;
            case 77:
               WorldBossControl.getInstance().openBossPanel();
               break;
            case 1032:
               AutumnHarvestFruitControl.getInstance().openPanel();
               break;
            case 1033:
               SoulInstallmentControl.getInstance().openPanel();
               break;
            case 1034:
               LvBuActivityControl.getInstance().openPanel();
               break;
            case 1036:
               SkinActivityControl.getInstance().openPanel();
               break;
            case 1037:
               BeastWorldControl.getInstance().openActivityPanel();
               break;
            case 1038:
               DeityWeaponLotteryControl.getInstance().requestData();
               break;
            case 1040:
               GhostPracticeControl.getInstance().openPanel();
               break;
            case 78:
               BonFireControl.getInstance().goToBonFire();
               break;
            case 1042:
               FubaoControl.getInstance().openPanel();
               break;
            case 1043:
               TrainingCampControl.getInstance().openPanel();
               break;
            case 1044:
               ActivityControl.getInstance().openDoubleMaterialPanel();
         }
      }
      
      protected function onQuickyhBtnClick(param1:MouseEvent) : void
      {
         var _loc3_:DisplayObject = param1.currentTarget as DisplayObject;
         var _loc2_:int = buttonQuickyArray.indexOf(_loc3_);
         doWhenQuickyBtnIndex(_loc2_);
      }
      
      protected function onTopBtnClick(param1:MouseEvent) : void
      {
         var _loc3_:DisplayObject = param1.currentTarget as DisplayObject;
         var _loc2_:int = buttonArray.indexOf(_loc3_);
         doWhenBtnIndex(_loc2_);
      }
      
      public function addStaticButton(param1:int) : void
      {
         if(!buttonArray[param1])
         {
            return;
         }
         this.addChild(buttonArray[param1]);
         hasButton[param1] = true;
         checkSpecial(param1);
      }
      
      public function addQuickyStaticButton(param1:int) : void
      {
         if(!buttonQuickyArray[param1])
         {
            return;
         }
         this.addChild(buttonQuickyArray[param1]);
         hasQuickyButton[param1] = true;
      }
      
      private function checkSpecial(param1:int) : void
      {
         switch(param1)
         {
            case 50:
               m_otherMc[50] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[50]);
               (m_otherMc[50] as MovieClip).addEventListener("click",onClickSpecial);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[50],24);
               break;
            case 59:
               m_otherMc[3] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[3]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[3],5);
               break;
            case 22:
               m_otherMc[0] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[0]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[0],6);
               break;
            case 10:
               m_otherMc[1] = Global.g_ResourcesManager.getResForDisObj("Fla_New_Mc") as MovieClip;
               this.addChild(m_otherMc[1]);
               SpecialRewardControl.getInstance().pushNewMovieClip(m_otherMc[1],7);
               break;
            case 4:
               net.protocol.postNewspaper.Send.sendRequiredOpenTime();
               m_otherMc[2] = Global.g_ResourcesManager.getResForDisObj("Fla_New_Mc") as MovieClip;
               this.addChild(m_otherMc[2]);
               SpecialRewardControl.getInstance().pushNewMovieClip(m_otherMc[2],8);
               break;
            case 1012:
               net.protocol.chuochuowo.Send.requestScratchData();
               m_otherMc[5] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[5]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[5],11);
               break;
            case 1005:
               SoulLevelRewardModule.getInstance();
               m_otherMc[6] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[6]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[6],15);
               break;
            case 70:
               m_otherMc[17] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[17]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[17],40);
               break;
            case 1039:
               m_otherMc[18] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[18]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[18],41);
               break;
            case 82:
               m_otherMc[109] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[109]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[109],109);
               break;
            case 83:
               m_otherMc[111] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[111]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[111],110);
               break;
            case 85:
               m_otherMc[113] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[113]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[113],111);
               break;
            case 86:
               m_otherMc[122] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[122]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[122],117);
               break;
            case 1058:
               m_otherMc[115] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[115]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[115],112);
               break;
            case 1059:
               m_otherMc[117] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[117]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[117],113);
               break;
            case 87:
               m_otherMc[128] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[128]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[128],121);
               break;
            case 88:
               m_otherMc[129] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[129]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[129],122);
               break;
            case 89:
               m_otherMc[133] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[133]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[133],124);
               break;
            case 90:
               m_otherMc[165] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[165]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[165],140);
               break;
            case 1060:
               m_otherMc[118] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[118]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[118],114);
               break;
            case 1064:
               m_otherMc[126] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[126]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[126],119);
               break;
            case 1065:
               m_otherMc[127] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[127]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[127],120);
               break;
            case 1067:
               m_otherMc[131] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[131]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[131],123);
               break;
            case 1068:
               m_otherMc[135] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[135]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[135],125);
               break;
            case 1069:
               m_otherMc[137] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[137]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[137],126);
               break;
            case 1070:
               m_otherMc[139] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[139]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[139],127);
               break;
            case 1071:
               m_otherMc[140] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[140]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[140],128);
               break;
            case 1072:
               m_otherMc[142] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[142]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[142],129);
               break;
            case 1075:
               m_otherMc[144] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[144]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[144],130);
               break;
            case 1073:
               m_otherMc[158] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[158]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[158],137);
               break;
            case 1077:
               m_otherMc[146] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[146]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[146],131);
               break;
            case 1078:
               m_otherMc[148] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[148]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[148],132);
               break;
            case 1079:
               m_otherMc[150] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[150]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[150],133);
               break;
            case 1080:
               m_otherMc[152] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[152]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[152],134);
               break;
            case 1081:
               m_otherMc[154] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[154]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[154],135);
               break;
            case 1084:
               m_otherMc[163] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[163]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[163],141);
               break;
            case 1082:
               m_otherMc[156] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[156]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[156],136);
               break;
            case 1083:
               m_otherMc[160] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[160]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[160],138);
               break;
            case 1061:
               m_otherMc[120] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[120]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[120],115);
               break;
            case 1062:
               m_otherMc[121] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[121]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[121],116);
               break;
            case 1063:
               m_otherMc[124] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[124]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[124],118);
               break;
            case 1002:
               m_otherMc[7] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[7]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[7],16);
               break;
            case 36:
               m_otherMc[8] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[8]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[8],17);
               break;
            case 37:
               m_otherMc[9] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[9]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[9],19);
               break;
            case 39:
               m_otherMc[10] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[10]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[10],20);
               break;
            case 41:
               m_otherMc[11] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[11]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[11],21);
               break;
            case 27:
               m_otherMc[12] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[12]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[12],22);
               break;
            case 1030:
               m_otherMc[13] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[13]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[13],23);
               break;
            case 1006:
               m_otherMc[14] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[14]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[14],27);
               break;
            case 1031:
               m_otherMc[15] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[15]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[15],31);
               break;
            case 44:
               m_otherMc[16] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[16]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[16],33);
               break;
            case 1045:
               m_otherMc[19] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[19]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[19],42);
               break;
            case 1046:
               m_otherMc[102] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[102]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[102],102);
               break;
            case 1044:
               m_otherMc[162] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[162]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[162],139);
               break;
            case 1015:
               m_otherMc[20] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[20]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[20],43);
               break;
            case 1042:
               m_otherMc[100] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[100]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[100],100);
               break;
            case 1018:
               m_otherMc[101] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[101]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[101],101);
               break;
            case 1051:
               m_otherMc[108] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[108]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[108],108);
               break;
            case 1026:
               m_otherMc[103] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[103]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[103],103);
               break;
            case 1011:
               m_otherMc[104] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[104]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[104],104);
               break;
            case 1032:
               m_otherMc[105] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[105]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[105],105);
               break;
            case 1049:
               m_otherMc[106] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[106]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[106],106);
               break;
            case 1023:
               m_otherMc[107] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[107]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[107],107);
               break;
            case 1043:
               m_otherMc[21] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
               this.addChild(m_otherMc[21]);
               SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[21],44);
               break;
            case 79:
               if(!m_otherMc[1046])
               {
                  m_otherMc[1046] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
                  this.addChild(m_otherMc[1046]);
                  SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[1046],45);
               }
               break;
            case 1048:
               if(!m_otherMc[1048])
               {
                  m_otherMc[1048] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
                  this.addChild(m_otherMc[1048]);
                  SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[1048],46);
               }
               break;
            case 1050:
               if(!m_otherMc[1050])
               {
                  m_otherMc[1050] = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
                  this.addChild(m_otherMc[1050]);
                  SpecialRewardControl.getInstance().pushMovieClip(m_otherMc[1050],47);
               }
         }
      }
      
      public function showBookAppointRoundEffect(param1:Boolean) : void
      {
      }
      
      public function showContractRoundEffect(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            if(!m_otherMc[134])
            {
               m_otherMc[134] = Global.g_ResourcesManager.getResForDisObj("Fla_Round_Mc") as MovieClip;
               m_otherMc[134].x = buttonArray[89].x - 5;
               m_otherMc[134].y = buttonArray[89].y - 5;
               _loc2_ = int(this.getChildIndex(buttonArray[89]));
               this.addChildAt(m_otherMc[134],_loc2_);
            }
            (m_otherMc[134] as MovieClip).visible = true;
         }
         else if(m_otherMc[134])
         {
            (m_otherMc[134] as MovieClip).visible = false;
         }
      }
      
      public function showTaoYuanFuLiRoundEffect(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            if(!m_otherMc[130])
            {
               m_otherMc[130] = Global.g_ResourcesManager.getResForDisObj("Fla_Round_Mc") as MovieClip;
               m_otherMc[130].x = buttonArray[88].x - 5;
               m_otherMc[130].y = buttonArray[88].y - 5;
               _loc2_ = int(this.getChildIndex(buttonArray[88]));
               this.addChildAt(m_otherMc[130],_loc2_);
            }
            (m_otherMc[130] as MovieClip).visible = true;
         }
         else if(m_otherMc[130])
         {
            (m_otherMc[130] as MovieClip).visible = false;
         }
      }
      
      public function showSignalChargeRoundEffect(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            if(!m_otherMc[119])
            {
               m_otherMc[119] = Global.g_ResourcesManager.getResForDisObj("Fla_Round_Mc") as MovieClip;
               m_otherMc[119].x = buttonArray[1060].x - 5;
               m_otherMc[119].y = buttonArray[1060].y - 5;
               _loc2_ = int(this.getChildIndex(buttonArray[1060]));
               this.addChildAt(m_otherMc[119],_loc2_);
            }
            (m_otherMc[119] as MovieClip).visible = true;
         }
         else if(m_otherMc[119])
         {
            (m_otherMc[119] as MovieClip).visible = false;
         }
      }
      
      public function showChargeRewardRoundEffect(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            if(!m_otherMc[116])
            {
               m_otherMc[116] = Global.g_ResourcesManager.getResForDisObj("Fla_Round_Mc") as MovieClip;
               m_otherMc[116].x = buttonArray[1058].x - 5;
               m_otherMc[116].y = buttonArray[1058].y - 5;
               _loc2_ = int(this.getChildIndex(buttonArray[1058]));
               this.addChildAt(m_otherMc[116],_loc2_);
            }
            (m_otherMc[116] as MovieClip).visible = true;
         }
         else if(m_otherMc[116])
         {
            (m_otherMc[116] as MovieClip).visible = false;
         }
      }
      
      public function showWeekActivityLimitRoundEffect(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            if(!m_otherMc[112])
            {
               m_otherMc[112] = Global.g_ResourcesManager.getResForDisObj("Fla_Round_Mc") as MovieClip;
               m_otherMc[112].x = buttonArray[83].x - 5;
               m_otherMc[112].y = buttonArray[83].y - 5;
               _loc2_ = int(this.getChildIndex(buttonArray[83]));
               this.addChildAt(m_otherMc[112],_loc2_);
            }
            (m_otherMc[112] as MovieClip).visible = true;
         }
         else if(m_otherMc[112])
         {
            (m_otherMc[112] as MovieClip).visible = false;
         }
      }
      
      public function showVeteranReturnRoundEffect(param1:Boolean) : void
      {
      }
      
      public function showNewPlayerSaveRoundEffect(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            if(!m_otherMc[110])
            {
               m_otherMc[110] = Global.g_ResourcesManager.getResForDisObj("Fla_Round_Mc") as MovieClip;
               m_otherMc[110].x = buttonArray[82].x - 5;
               m_otherMc[110].y = buttonArray[82].y - 5;
               _loc2_ = int(this.getChildIndex(buttonArray[82]));
               this.addChildAt(m_otherMc[110],_loc2_);
            }
            (m_otherMc[110] as MovieClip).visible = true;
         }
         else if(m_otherMc[110])
         {
            (m_otherMc[110] as MovieClip).visible = false;
         }
      }
      
      public function showRedPacketRoundEffect(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         if(param1)
         {
            if(!m_otherMc[1051])
            {
               m_otherMc[1051] = Global.g_ResourcesManager.getResForDisObj("Fla_Round_Mc") as MovieClip;
               m_otherMc[1051].x = buttonArray[1050].x - 5;
               m_otherMc[1051].y = buttonArray[1050].y - 5;
               _loc2_ = int(this.getChildIndex(buttonArray[1050]));
               this.addChildAt(m_otherMc[1051],_loc2_);
            }
            (m_otherMc[1051] as MovieClip).visible = true;
         }
         else if(m_otherMc[1051])
         {
            (m_otherMc[1051] as MovieClip).visible = false;
         }
      }
      
      private function onClickSpecial(param1:MouseEvent) : void
      {
         var _loc2_:int = m_otherMc.indexOf(param1.currentTarget);
         doWhenBtnIndex(_loc2_);
      }
      
      private function checkSpecialPosition(param1:int) : void
      {
         switch(param1)
         {
            case 59:
               if(m_otherMc[3])
               {
                  m_otherMc[3].x = buttonArray[param1].x + 30;
                  m_otherMc[3].y = buttonArray[param1].y;
               }
               break;
            case 22:
               if(m_otherMc[0])
               {
                  m_otherMc[0].x = buttonArray[param1].x + 45;
                  m_otherMc[0].y = buttonArray[param1].y;
               }
               break;
            case 10:
               if(m_otherMc[1])
               {
                  m_otherMc[1].x = buttonArray[param1].x + 15;
                  m_otherMc[1].y = buttonArray[param1].y;
               }
               break;
            case 4:
               if(m_otherMc[2])
               {
                  m_otherMc[2].x = buttonArray[param1].x + 15;
                  m_otherMc[2].y = buttonArray[param1].y;
               }
               break;
            case 1012:
               if(m_otherMc[5])
               {
                  m_otherMc[5].x = buttonArray[param1].x + 23;
                  m_otherMc[5].y = buttonArray[param1].y;
               }
               break;
            case 1005:
               if(m_otherMc[6])
               {
                  m_otherMc[6].x = buttonArray[param1].x + 33;
                  m_otherMc[6].y = buttonArray[param1].y;
               }
               break;
            case 70:
               if(m_otherMc[17])
               {
                  m_otherMc[17].x = buttonArray[param1].x + 33;
                  m_otherMc[17].y = buttonArray[param1].y;
               }
               break;
            case 1002:
               if(m_otherMc[7])
               {
                  m_otherMc[7].x = buttonArray[param1].x + 33;
                  m_otherMc[7].y = buttonArray[param1].y;
               }
               break;
            case 36:
               if(m_otherMc[8])
               {
                  m_otherMc[8].x = buttonArray[param1].x + 33;
                  m_otherMc[8].y = buttonArray[param1].y;
               }
               break;
            case 37:
               if(m_otherMc[9])
               {
                  m_otherMc[9].x = buttonArray[param1].x + 33;
                  m_otherMc[9].y = buttonArray[param1].y;
               }
               break;
            case 39:
               if(m_otherMc[10])
               {
                  m_otherMc[10].x = buttonArray[param1].x + 33;
                  m_otherMc[10].y = buttonArray[param1].y;
               }
               break;
            case 40:
               break;
            case 41:
               if(m_otherMc[11])
               {
                  m_otherMc[11].x = buttonArray[param1].x + 33;
                  m_otherMc[11].y = buttonArray[param1].y;
               }
               break;
            case 27:
               if(m_otherMc[12])
               {
                  m_otherMc[12].x = buttonArray[param1].x + 33;
                  m_otherMc[12].y = buttonArray[param1].y;
               }
               break;
            case 1030:
               if(m_otherMc[13])
               {
                  m_otherMc[13].x = buttonArray[param1].x + 33;
                  m_otherMc[13].y = buttonArray[param1].y;
               }
               break;
            case 1006:
               if(m_otherMc[14])
               {
                  m_otherMc[14].x = buttonArray[param1].x + 33;
                  m_otherMc[14].y = buttonArray[param1].y;
               }
               break;
            case 1031:
               if(m_otherMc[15])
               {
                  m_otherMc[15].x = buttonArray[param1].x + 33;
                  m_otherMc[15].y = buttonArray[param1].y;
               }
               break;
            case 44:
               if(m_otherMc[16])
               {
                  m_otherMc[16].x = buttonArray[param1].x + 33;
                  m_otherMc[16].y = buttonArray[param1].y;
               }
               break;
            case 50:
               if(m_otherMc[param1])
               {
                  m_otherMc[param1].x = buttonArray[param1].x + 41;
                  m_otherMc[param1].y = buttonArray[param1].y;
               }
               break;
            case 1045:
               if(m_otherMc[19])
               {
                  m_otherMc[19].x = buttonArray[param1].x + 33;
                  m_otherMc[19].y = buttonArray[param1].y;
               }
               break;
            case 1046:
               if(m_otherMc[102])
               {
                  m_otherMc[102].x = buttonArray[param1].x + 33;
                  m_otherMc[102].y = buttonArray[param1].y;
               }
               break;
            case 1015:
               if(m_otherMc[20])
               {
                  m_otherMc[20].x = buttonArray[param1].x + 33;
                  m_otherMc[20].y = buttonArray[param1].y;
               }
               break;
            case 1042:
               if(m_otherMc[100])
               {
                  m_otherMc[100].x = buttonArray[param1].x + 33;
                  m_otherMc[100].y = buttonArray[param1].y;
               }
               break;
            case 1018:
               if(m_otherMc[101])
               {
                  m_otherMc[101].x = buttonArray[param1].x + 33;
                  m_otherMc[101].y = buttonArray[param1].y;
               }
               break;
            case 1051:
               if(m_otherMc[108])
               {
                  m_otherMc[108].x = buttonArray[param1].x + 33;
                  m_otherMc[108].y = buttonArray[param1].y;
               }
               break;
            case 1026:
               if(m_otherMc[103])
               {
                  m_otherMc[103].x = buttonArray[param1].x + 33;
                  m_otherMc[103].y = buttonArray[param1].y;
               }
               break;
            case 1011:
               if(m_otherMc[104])
               {
                  m_otherMc[104].x = buttonArray[param1].x + 33;
                  m_otherMc[104].y = buttonArray[param1].y;
               }
               break;
            case 1032:
               if(m_otherMc[105])
               {
                  m_otherMc[105].x = buttonArray[param1].x + 33;
                  m_otherMc[105].y = buttonArray[param1].y;
               }
               break;
            case 1049:
               if(m_otherMc[106])
               {
                  m_otherMc[106].x = buttonArray[param1].x + 33;
                  m_otherMc[106].y = buttonArray[param1].y;
               }
               break;
            case 1023:
               if(m_otherMc[107])
               {
                  m_otherMc[107].x = buttonArray[param1].x + 33;
                  m_otherMc[107].y = buttonArray[param1].y;
               }
               break;
            case 1058:
               if(m_otherMc[115])
               {
                  m_otherMc[115].x = buttonArray[param1].x + 33;
                  m_otherMc[115].y = buttonArray[param1].y;
               }
               break;
            case 1059:
               if(m_otherMc[117])
               {
                  m_otherMc[117].x = buttonArray[param1].x + 33;
                  m_otherMc[117].y = buttonArray[param1].y;
               }
               break;
            case 87:
               if(m_otherMc[128])
               {
                  m_otherMc[128].x = buttonArray[param1].x + 33;
                  m_otherMc[128].y = buttonArray[param1].y;
               }
               break;
            case 88:
               if(m_otherMc[129])
               {
                  m_otherMc[129].x = buttonArray[param1].x + 33;
                  m_otherMc[129].y = buttonArray[param1].y;
               }
               break;
            case 89:
               if(m_otherMc[133])
               {
                  m_otherMc[133].x = buttonArray[param1].x + 33;
                  m_otherMc[133].y = buttonArray[param1].y;
               }
               break;
            case 90:
               if(m_otherMc[165])
               {
                  m_otherMc[165].x = buttonArray[param1].x + 33;
                  m_otherMc[165].y = buttonArray[param1].y;
               }
               break;
            case 1043:
               if(m_otherMc[21])
               {
                  m_otherMc[21].x = buttonArray[param1].x + 33;
                  m_otherMc[21].y = buttonArray[param1].y;
               }
               break;
            case 79:
               if(m_otherMc[1046])
               {
                  m_otherMc[1046].x = buttonArray[param1].x + 33;
                  m_otherMc[1046].y = buttonArray[param1].y;
               }
               break;
            case 1048:
               if(m_otherMc[1048])
               {
                  m_otherMc[1048].x = buttonArray[param1].x + 33;
                  m_otherMc[1048].y = buttonArray[param1].y;
               }
               break;
            case 1050:
               if(m_otherMc[1050])
               {
                  m_otherMc[1050].x = buttonArray[param1].x + 33;
                  m_otherMc[1050].y = buttonArray[param1].y;
               }
               break;
            case 1039:
               if(m_otherMc[18])
               {
                  m_otherMc[18].x = buttonArray[param1].x + 33;
                  m_otherMc[18].y = buttonArray[param1].y;
               }
               break;
            case 82:
               if(m_otherMc[109])
               {
                  m_otherMc[109].x = buttonArray[param1].x + 33;
                  m_otherMc[109].y = buttonArray[param1].y;
               }
               break;
            case 83:
               if(m_otherMc[111])
               {
                  m_otherMc[111].x = buttonArray[param1].x + 33;
                  m_otherMc[111].y = buttonArray[param1].y;
               }
               break;
            case 85:
               if(m_otherMc[113])
               {
                  m_otherMc[113].x = buttonArray[param1].x + 33;
                  m_otherMc[113].y = buttonArray[param1].y;
               }
               break;
            case 86:
               if(m_otherMc[122])
               {
                  m_otherMc[122].x = buttonArray[param1].x + 33;
                  m_otherMc[122].y = buttonArray[param1].y;
               }
               break;
            case 1060:
               if(m_otherMc[118])
               {
                  m_otherMc[118].x = buttonArray[param1].x + 33;
                  m_otherMc[118].y = buttonArray[param1].y;
               }
               break;
            case 1064:
               if(m_otherMc[126])
               {
                  m_otherMc[126].x = buttonArray[param1].x + 33;
                  m_otherMc[126].y = buttonArray[param1].y;
               }
               break;
            case 1065:
               if(m_otherMc[127])
               {
                  m_otherMc[127].x = buttonArray[param1].x + 33;
                  m_otherMc[127].y = buttonArray[param1].y;
               }
               break;
            case 1067:
               if(m_otherMc[131])
               {
                  m_otherMc[131].x = buttonArray[param1].x + 33;
                  m_otherMc[131].y = buttonArray[param1].y;
               }
               break;
            case 1068:
               if(m_otherMc[135])
               {
                  m_otherMc[135].x = buttonArray[param1].x + 33;
                  m_otherMc[135].y = buttonArray[param1].y;
               }
               break;
            case 1069:
               if(m_otherMc[137])
               {
                  m_otherMc[137].x = buttonArray[param1].x + 33;
                  m_otherMc[137].y = buttonArray[param1].y;
               }
               break;
            case 1070:
               if(m_otherMc[139])
               {
                  m_otherMc[139].x = buttonArray[param1].x + 33;
                  m_otherMc[139].y = buttonArray[param1].y;
               }
               break;
            case 1071:
               if(m_otherMc[140])
               {
                  m_otherMc[140].x = buttonArray[param1].x + 33;
                  m_otherMc[140].y = buttonArray[param1].y;
               }
               break;
            case 1072:
               if(m_otherMc[142])
               {
                  m_otherMc[142].x = buttonArray[param1].x + 33;
                  m_otherMc[142].y = buttonArray[param1].y;
               }
               break;
            case 1075:
               if(m_otherMc[144])
               {
                  m_otherMc[144].x = buttonArray[param1].x + 33;
                  m_otherMc[144].y = buttonArray[param1].y;
               }
               break;
            case 1073:
               if(m_otherMc[158])
               {
                  m_otherMc[158].x = buttonArray[param1].x + 33;
                  m_otherMc[158].y = buttonArray[param1].y;
               }
               break;
            case 1077:
               if(m_otherMc[146])
               {
                  m_otherMc[146].x = buttonArray[param1].x + 33;
                  m_otherMc[146].y = buttonArray[param1].y;
               }
               break;
            case 1078:
               if(m_otherMc[148])
               {
                  m_otherMc[148].x = buttonArray[param1].x + 33;
                  m_otherMc[148].y = buttonArray[param1].y;
               }
               break;
            case 1079:
               if(m_otherMc[150])
               {
                  m_otherMc[150].x = buttonArray[param1].x + 33;
                  m_otherMc[150].y = buttonArray[param1].y;
               }
               break;
            case 1080:
               if(m_otherMc[152])
               {
                  m_otherMc[152].x = buttonArray[param1].x + 33;
                  m_otherMc[152].y = buttonArray[param1].y;
               }
               break;
            case 1081:
               if(m_otherMc[154])
               {
                  m_otherMc[154].x = buttonArray[param1].x + 33;
                  m_otherMc[154].y = buttonArray[param1].y;
               }
               break;
            case 1084:
               if(m_otherMc[163])
               {
                  m_otherMc[163].x = buttonArray[param1].x + 33;
                  m_otherMc[163].y = buttonArray[param1].y;
               }
               break;
            case 1082:
               if(m_otherMc[156])
               {
                  m_otherMc[156].x = buttonArray[param1].x + 33;
                  m_otherMc[156].y = buttonArray[param1].y;
               }
               break;
            case 1083:
               if(m_otherMc[160])
               {
                  m_otherMc[160].x = buttonArray[param1].x + 33;
                  m_otherMc[160].y = buttonArray[param1].y;
               }
               break;
            case 1061:
               if(m_otherMc[120])
               {
                  m_otherMc[120].x = buttonArray[param1].x + 33;
                  m_otherMc[120].y = buttonArray[param1].y;
               }
               break;
            case 1062:
               if(m_otherMc[121])
               {
                  m_otherMc[121].x = buttonArray[param1].x + 33;
                  m_otherMc[121].y = buttonArray[param1].y;
               }
               break;
            case 1063:
               if(m_otherMc[124])
               {
                  m_otherMc[124].x = buttonArray[param1].x + 33;
                  m_otherMc[124].y = buttonArray[param1].y;
               }
               break;
            case 1044:
               if(m_otherMc[162])
               {
                  m_otherMc[162].x = buttonArray[param1].x + 33;
                  m_otherMc[162].y = buttonArray[param1].y;
               }
         }
      }
      
      public function doGetExpBuff() : void
      {
         net.protocol.soul.Send.sendGetExpBuff(1);
      }
      
      public function setVisible(param1:Boolean) : void
      {
         if(param1)
         {
            DisplayTool.playMovieClip(buttonArray[27]);
            DisplayTool.playMovieClip(this);
         }
         else
         {
            DisplayTool.stopMovieClip(buttonArray[27]);
            DisplayTool.stopMovieClip(this);
         }
      }
      
      public function addDynamicBtn(param1:int, param2:DisplayObject = null) : void
      {
         if(btnStaticShowIndexArray.indexOf(param1) == -1)
         {
            return;
         }
         if(buttonArray[param1])
         {
            return;
         }
         if(param2 == null)
         {
            param2 = Global.g_ResourcesManager.getResForDisObj(btnName[param1]);
            param2.addEventListener("click",onTopBtnClick);
         }
         buttonArray[param1] = param2;
         if(param2)
         {
            this.addChild(param2);
         }
         hasButton[param1] = true;
         checkSpecial(param1);
         this.resetBtnPos();
      }
      
      public function removeDynamicButton(param1:int) : void
      {
         if(buttonArray[param1] && hasButton[param1])
         {
            this.removeChild(buttonArray[param1]);
         }
         hasButton[param1] = false;
         buttonArray[param1] = null;
         this.resetBtnPos();
      }
      
      public function addButtonOld(param1:int, param2:DisplayObject) : void
      {
      }
      
      public function removeButton(param1:int) : void
      {
      }
      
      public function setButtonVisible(param1:int, param2:Boolean) : void
      {
      }
      
      public function resetPosition() : void
      {
      }
      
      public function addOrRemoveActivityButton(param1:Boolean, param2:* = null) : void
      {
      }
      
      public function addOrRemoveGPExperience(param1:Boolean, param2:* = null) : void
      {
      }
      
      public function addOrRemoveInviteFriends(param1:Boolean, param2:* = null) : void
      {
      }
      
      public function addOrRemoveNewsPaperButton(param1:Boolean, param2:* = null) : void
      {
      }
      
      public function addOrRemoveWarDrumButton(param1:Boolean, param2:* = null) : void
      {
      }
      
      public function addOrRemoveHeroOrderButton(param1:Boolean, param2:* = null) : void
      {
      }
      
      public function addOrRemoveTaskButton(param1:Boolean, param2:* = null) : void
      {
      }
      
      public function addOrRemoveMidAutumn(param1:Boolean, param2:* = null) : void
      {
      }
      
      public function addOrRemoveTowerButton(param1:Boolean, param2:* = null) : void
      {
      }
      
      public function addOrRemoveAchievementButton(param1:Boolean, param2:* = null) : void
      {
      }
      
      private function initspecial() : void
      {
         if(buttonArray[1006] != null)
         {
         }
      }
      
      private function changeBtn() : void
      {
         if(buttonArray[1006] != null)
         {
         }
      }
   }
}

