package utils
{
   import addiction.AddictionCheck;
   import cfg.Global;
   import cfg.staticCFG;
   import control.AchieveControl;
   import control.catchCat.CatchCatModule;
   import control.data.DataSoulPalace;
   import control.gp.GPControl;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import control.practiceTower.PracticeTowerControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import control.ui.SocialControl;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.vip.VipEvent;
   import func.PKRace.PKRaceControl;
   import func.Poster.FirstRechargeControl;
   import func.WeekRecharge.WeekRechargeCallback;
   import func.WeekRecharge.WeekRrchareControl;
   import func.barracks.godCamp.GodCampControl;
   import func.chuoPaoPao.ChuoPaoPaoControl;
   import func.handBook.HandBookModule;
   import func.kingdom.KingdomModule;
   import func.mallActivity.MallMainViewControl;
   import func.mission.MissionModule;
   import func.nation.invest.NationInvestControl;
   import func.newOrbment.NewOrbmentControl;
   import func.secretShop.SecretShopControl;
   import func.soulSkin.SoulSkinControl;
   import func.sportGameThird.SportGameThirdControl;
   import module.ModuleManager;
   import module.StaticModule;
   import newFunc.auction.AuctionControl;
   import newFunc.beastWordMap.BeastWorldControl;
   import newFunc.bonFire.BonFireControl;
   import newFunc.bonFire.BonFireSend;
   import newFunc.dailyQuestioning.DailyQuestioningControl;
   import newFunc.fairRace.FairRaceControl;
   import newFunc.mentalMethod.MentalMethodControl;
   import newFunc.scorpion.scorpionControl;
   import newFunc.teamHall.TeamHallControl;
   import newFunc.thousandTower.ThousandTowerControl;
   import newFunc.thousandTower.WeekAdventureControl;
   import newFunc.weekActivityLimit.WeekActivityLimitControl;
   import newFunc.worldTreasure.WorldTreasureControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.mainUI.tigerTreasureBox.TigerMachineModule;
   import ui.newSoulSkill.SoulSkillControl;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingControl;
   import ui.shop.ShopControl;
   import ui.soul.SoulControl;
   import ui.soul.soulInfo.weaponSoul.SoulTreasureControl;
   
   public class LinkUtils
   {
      
      public function LinkUtils()
      {
         super();
      }
      
      public static function gotoTask(param1:int, param2:int, param3:int = 0) : void
      {
         var _loc7_:String = null;
         var _loc5_:PromptMsgCanCallBack = null;
         var _loc4_:MallData = null;
         var _loc6_:PropBaseData = null;
         if(param1 == 1)
         {
            switch(param2)
            {
               case 1:
                  PKRaceControl.getInstance().openPKRacePanel();
                  break;
               case 2:
                  RoomControl.getInstance().open1V1Room();
                  break;
               case 3:
                  RoomControl.getInstance().openAllPkRoomListPanel(2,1);
                  break;
               case 4:
                  PKKingControl.getInstance().enterPKKingRoom();
                  break;
               case 5:
                  NewOrbmentControl.getInstance().openOrbmentPanel();
                  NewOrbmentControl.getInstance().setCurrentPanel(1);
                  break;
               case 6:
                  NewOrbmentControl.getInstance().openOrbmentPanel();
                  NewOrbmentControl.getInstance().setCurrentPanel(2);
                  break;
               case 7:
                  CatchCatModule.getInstance().openPanel();
                  break;
               case 8:
                  KingdomModule.getInstance().openPanel();
                  break;
               case 9:
                  MallMainViewControl.getInstance().openMallMainView();
                  break;
               case 10:
                  if(!WeekRechargeCallback.openWeekGift)
                  {
                     PromptControl.getInstance().autoDestroyText("活动在周五-周日才开启");
                     return;
                  }
                  WeekRrchareControl.getInstance().openPanel();
                  break;
               case 11:
                  SecretShopControl.getInstance().openMainPanel();
                  break;
               case 12:
                  FirstRechargeControl.getInstance().openPanel();
                  break;
               case 13:
                  if(staticCFG.isCommonArea())
                  {
                     PromptControl.getInstance().autoDestroyText("当前场景中无法前往");
                     return;
                  }
                  AdventureMapContorl.getInstance().openOrClosePanel();
                  break;
               case 14:
                  GPControl.getInstance().openPanel();
                  break;
               case 15:
                  TigerMachineModule.getInstance().openRewardPanel();
                  break;
               case 16:
                  GodCampControl.getInstance().openCurrentPanel();
                  break;
               case 17:
                  PracticeTowerControl.getInstance().onOpenConquer();
                  break;
               case 18:
                  ChuoPaoPaoControl.getInstance().openStartPanel();
                  break;
               case 19:
                  ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
                  break;
               case 20:
                  ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
                  break;
               case 21:
                  SoulControl.getInstance().openSealLotteryPanel();
                  break;
               case 22:
                  KingdomModule.getInstance().openPanel();
                  KingdomModule.getInstance().openAnimalCampPanel();
                  break;
               case 23:
                  BeastWorldControl.getInstance().openPanel();
                  break;
               case 24:
                  SoulControl.getInstance().openPanel();
                  break;
               case 25:
                  DailyQuestioningControl.getInstance().openPanel();
                  break;
               case 26:
                  SoulControl.getInstance().openPanel();
                  SoulControl.getInstance().switchTab(7);
                  break;
               case 27:
                  WorldTreasureControl.getInstance().openPanel();
                  break;
               case 28:
                  PracticeTowerControl.getInstance().onOpenWolong();
                  break;
               case 29:
                  GodCampControl.getInstance().openMentalMethodPanel();
                  break;
               case 30:
                  SoulControl.getInstance().openPanel();
                  break;
               case 31:
                  SocialControl.getInstance().openOrCloseSocialPanel();
                  break;
               case 32:
                  AchieveControl.getInstance().openPanel();
                  break;
               case 33:
                  NationInvestControl.getInstance().autoChooseToOpen();
                  break;
               case 34:
                  PracticeTowerControl.getInstance().openPanel();
                  break;
               case 35:
                  HandBookModule.getInstance().openPanel();
                  break;
               case 36:
                  AuctionControl.getInstance().openPanel();
                  break;
               case 37:
                  MentalMethodControl.getInstance().openPanel();
                  break;
               case 38:
                  FairRaceControl.getInstance().openPanel();
                  break;
               case 39:
                  SportGameThirdControl.getInstance().openPanel(5);
                  break;
               case 40:
                  TeamHallControl.getInstance().openTeamHall();
                  break;
               case 41:
                  SoulSkinControl.getInstance().changeSlot(SoulModel.getInstance().getCurSoulId());
                  SoulSkinControl.getInstance().openSkinPanel();
                  break;
               case 42:
                  AchieveControl.getInstance().openPage = 3;
                  AchieveControl.getInstance().openPanel();
                  break;
               case 43:
                  MentalMethodControl.getInstance().openPanel(1,4);
                  break;
               case 44:
                  ThousandTowerControl.getInstance().openThousandTower();
                  break;
               case 45:
                  if(!GPControl.getInstance().IAmGP)
                  {
                     Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
                     return;
                  }
                  DataSoulPalace.getInstance().openLevelUp(SoulModel.getInstance().getCurSoulId());
                  ModuleManager.getInstance().openPanel(StaticModule.name_SoulPalace);
                  break;
               case 46:
                  SoulSkillControl.getInstance().openPanel();
                  SoulSkillControl.getInstance().changeSlot(SoulModel.getInstance().getCurSoulId());
                  break;
               case 47:
                  SoulControl.getInstance().openPanel();
                  SoulControl.getInstance().switchTab(2);
                  break;
               case 48:
                  SoulControl.getInstance().openInscriptionFlag = true;
                  SoulControl.getInstance().openPanel();
                  SoulControl.getInstance().switchTab(3);
                  break;
               case 49:
                  SoulTreasureControl.getInstance.showMainPanel();
                  break;
               case 50:
                  SoulControl.getInstance().openWeaponSoul = true;
                  SoulControl.getInstance().openPanel();
                  SoulControl.getInstance().switchTab(3);
                  break;
               case 51:
                  SoulControl.getInstance().openPanel();
                  SoulControl.getInstance().switchTab(3);
                  break;
               case 52:
                  MentalMethodControl.getInstance().openPanel(1,1);
                  break;
               case 53:
                  scorpionControl.getInstance().openPutSoulPanel();
                  break;
               case 54:
                  if(BonFireControl.getInstance().answerStatus == 0)
                  {
                     _loc7_ = "开启后需要在固定时间内完成本次答题活动，确定开启吗？";
                     _loc5_ = new PromptMsgCanCallBack(_loc7_,"系统提示",4,openAnswer);
                     PromptWindowControl.getInstance().prompt(_loc5_);
                  }
                  else
                  {
                     BonFireControl.getInstance().openAnswerPanel();
                     MissionModule.getInstance().hideMissionListPanel();
                  }
                  break;
               case 55:
                  SoulSkillControl.getInstance().switchTab(2);
                  SoulSkillControl.getInstance().openPanel();
                  break;
               case 83:
                  WeekActivityLimitControl.getInstance().openPanel();
                  break;
               case 84:
                  WeekAdventureControl.getInstance().openPanel();
                  break;
               case 100:
                  AddictionCheck.showPayViewCheck();
                  break;
               case 101:
                  _loc4_ = MallDataControl.getInstance().getMallDataByIdAndMoney(param3,3);
                  _loc6_ = _loc4_.prop;
                  ShopControl.getInstance().openBuyWindow(_loc6_,2,0,_loc4_,true);
            }
         }
         else if(param1 == 2)
         {
            if(staticCFG.isCommonArea())
            {
               PromptControl.getInstance().autoDestroyText("在当前场景中，无法打开新副本！");
               return;
            }
            switch(param2)
            {
               case 100:
                  BonFireControl.getInstance().goToBonFire();
                  break;
               case 730002:
                  PracticeTowerControl.getInstance().onOpenJianzhong();
                  break;
               case 700001:
                  PracticeTowerControl.getInstance().onOpenSpeed();
                  break;
               case 710001:
                  PracticeTowerControl.getInstance().openPrepareFight();
                  break;
               default:
                  AdventureMapContorl.getInstance().openToPass(param2);
            }
         }
      }
      
      private static function openAnswer() : void
      {
         BonFireSend.sendBonFireAnswerSelect(0,1);
      }
   }
}

