package state.game
{
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.staticCFG;
   import control.AchieveControl;
   import control.CheckHallControl;
   import control.DeactiveControl;
   import control.DelayManage;
   import control.GameStateControl;
   import control.HintTextControl;
   import control.KeyControl;
   import control.LogoutTipManager;
   import control.RegistControl;
   import control.TopPetControl;
   import control.activity.IActivity;
   import control.catchCat.CatchCatCheck;
   import control.data.DataBackpackControl;
   import control.data.DataMedalControl;
   import control.data.DataMonsterControl;
   import control.data.DataPassControl;
   import control.data.DataSkillControl;
   import control.data.DataSoulAvatarControl;
   import control.data.DataSoulControl;
   import control.data.DataVipControl;
   import control.map.MapInteractiveControl;
   import control.map.MapSwitchControl;
   import control.net.NetLogControl;
   import control.practiceTower.PracticeTowerControl;
   import control.ridePet.RidePetControl;
   import control.ui.ChatControl;
   import control.ui.ChatMessageControl;
   import control.ui.SocialControl;
   import control.ui.UILoginControl;
   import cookie.CacheData;
   import data.GameData;
   import data.ServerList;
   import debuge.DebugChat;
   import debuge.DebugeManage;
   import event.GameEvent;
   import flash.system.IME;
   import func.MieMieYear.protocal.MieMieYearSend;
   import func.Poster.PKposter;
   import func.VeteranReturn.VeteranReturnSend;
   import func.WeekRecharge.WeekRechargeSend;
   import func.ZhouYuActivity.ZhouYuActivitySend;
   import func.adventureContract.AdventureContractSend;
   import func.anniversary.AnniversaryModule;
   import func.awakeWeaponSystem.protocal.WeaponMaterialSend;
   import func.barracks.godCamp.GodCampControl;
   import func.barracks.protocal.GodCampSend;
   import func.buttonLog.ButtonLogModule;
   import func.changcheng.ChangChengSend;
   import func.chaosDemo.data.CDSend;
   import func.desperatePass.DesperatePassSend;
   import func.drawlots.DrawLotsSend;
   import func.driveYearBeast.DriveYearBeastSend;
   import func.extendBag.ExtendBagModule;
   import func.fakeWolong.FakeWolongModule;
   import func.fireWork.FireWorkSend;
   import func.gradualOpen.GradualOpenModule;
   import func.guardianHeart.GuardianHeartSend;
   import func.hell.hellDoor.HellDoorControl;
   import func.horoscope.HoroscopeControl;
   import func.horoscope.HoroscopeSend;
   import func.hotBloodFight.HotBloodFightSend;
   import func.kingdom.kingdomTower.KingdomTowerControl;
   import func.luckySoul.protocal.LuckySoulSend;
   import func.magicWeekActivity.MagicWeekActivityControl;
   import func.magicWeekActivity.MagicWeekActivitySend;
   import func.mizang.MiZangSend;
   import func.moonReunion.MoonReunionSend;
   import func.nation.UnitedNationsModule;
   import func.newYear2026.NewYear2026Send;
   import func.newYearCharge.NewYearChargeSend;
   import func.orbment.OrbmentSoulLineConfig;
   import func.orbment.skill.OrbmentSkillConfig;
   import func.secretShop.protocal.SecretShopSend;
   import func.secretTreasure.SecretTreasureControl;
   import func.sevenDay.SevenDaySend;
   import func.signGift.SignGiftSend;
   import func.signIn.ModuleUseMainFuncControl;
   import func.skinReserveActivity.SkinReserveSend;
   import func.solaTermGiftBag.SolaTermGiftBagSend;
   import func.soulLevelReward.forbiddenTask.ForbiddenTaskControl;
   import func.soulStarSplendor.SoulStarSplendorSend;
   import func.sportGameThird.protocal.ChiBiSend;
   import func.sportGameThird.protocal.SportSend;
   import func.springGPReward.SpringGPRewardControl;
   import func.taoYuanFuLi.TaoYuanFuLiSend;
   import func.tenguCity.TenguCityModule;
   import func.theRevenant.TheRevenantSend;
   import func.weekActivity.WeekActivityControl;
   import func.weekActivity.WeekActivitySend;
   import func.wuDao.WuDaoSend;
   import func.xiLeYuanXiao.XiLeYuanXiaoSend;
   import func.yuandan2015.Yuandan2015Send;
   import func.yunTai.YunTaiSend;
   import func.zhenZhangLiao.ZhenZhangLiaoSend;
   import module.ModuleManager;
   import module.StaticModule;
   import net.SendData;
   import net.SocketsBuffControl;
   import net.protocol.achieve.Send;
   import net.protocol.activity.laborday.LabordaySend;
   import net.protocol.adventure.Send;
   import net.protocol.charge.Send;
   import net.protocol.fishGame.FishGameSend;
   import net.protocol.godSelected.Send;
   import net.protocol.handBook.Send;
   import net.protocol.inviteFriends.Send;
   import net.protocol.kingdom.KingdomSend;
   import net.protocol.logon.Send;
   import net.protocol.mail.Send;
   import net.protocol.mall.MallSend;
   import net.protocol.mallActivity.Send;
   import net.protocol.nation.Send;
   import net.protocol.newTask.Send;
   import net.protocol.orbment.Send;
   import net.protocol.pass.Send;
   import net.protocol.planttree.PlantTreeSend;
   import net.protocol.signIn.SignInSend;
   import net.protocol.soul.Send;
   import net.protocol.speedCompete.Send;
   import net.protocol.superEvolution.Send;
   import net.protocol.unifyTask.Send;
   import net.protocol.vip.Send;
   import newFunc.ActivitySend;
   import newFunc.animalCamp.AnimalCampSend;
   import newFunc.auction.AuctionSend;
   import newFunc.autumnHarvestFruit.AutumnHarvestFruitSend;
   import newFunc.bookAppoint.BookAppointPanelSend;
   import newFunc.chargeReward.ChargeRewardSend;
   import newFunc.deityWeapon.DeityWeaponSend;
   import newFunc.fiveYear.FiverYearSend;
   import newFunc.ghostPractice.GhostPracticeSend;
   import newFunc.goldWeaponRise.GoldWeaponRiseSend;
   import newFunc.hellSevenGod.HellSevenGodSend;
   import newFunc.mentalMethod.MentalMethodSend;
   import newFunc.newPlayerSave.NewPlayerSaveSend;
   import newFunc.qiHunPass.data.QiHunPassSend;
   import newFunc.signalCharge.signalChargeSend;
   import newFunc.soulInstallment.SoulInstallmentSend;
   import newFunc.starNightDance.StarNightDanceSend;
   import newFunc.weekActivityLimit.WeekActivityLimitSend;
   import secondLoading.SecLoadingControl;
   import subFuncControl.pkReward2v2.PkReward2v2Control;
   import ui.activity.ActivityButtonContorl;
   import ui.backpack.BackpackControl;
   import ui.backpack.EnergyUseControl;
   import ui.dinasol.DinasolControl;
   import ui.inviteFriends.InviteFriendsSend;
   import ui.loading.FightLoadingControl;
   import ui.log.LogManager;
   import ui.mainUI.MainUIContorl;
   import ui.mainUI.tigerTreasureBox.TigerMachineModule;
   import ui.masterApprentice.MasterApprenticeSend;
   import ui.newGuide.NewGuideControl;
   import ui.newTower.protocal.NewTowerSend;
   import ui.preventIndulge.PreventIndulgeControl;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import ui.topButton.TopButtonControl;
   import wx.ScrollControl;
   
   public final class StateGamePlay extends AbsStateGame
   {
      
      private var m_hasInitOnce:Boolean = false;
      
      public function StateGamePlay()
      {
         super();
      }
      
      override protected function init() : void
      {
         m_type = 6;
      }
      
      public function initAllActivity() : void
      {
         FakeWolongModule.getInstance();
      }
      
      public function addInit(param1:Function) : void
      {
      }
      
      override protected function initOnceWhenEnter() : void
      {
         var _loc1_:IActivity = null;
         initAllActivity();
         if(!m_hasInitOnce)
         {
            SendData.g_netLog = NetLogControl.getInstance();
            ServerList.origionLine = ServerList.lineId;
            DataSoulControl.getInstance();
            DataVipControl.getInstance();
            DataMedalControl.getInstance();
            DataPassControl.getInstance();
            SecLoadingControl.getInstance().destroy();
            KeyControl.readKey();
            Global.g_SceneManager.initGameScene();
            ChatControl.getInstance().initChat();
            DataMonsterControl.getInstance();
            DataSkillControl.getInstance();
            OrbmentSkillConfig.getInstance();
            DataSoulAvatarControl.getInstance();
            OrbmentSoulLineConfig.getInstance().initSoulLine();
            CacheData.getInstance().initData();
            MainUIContorl.getInstance().init();
            DebugChat.getInstance().init();
            PreventIndulgeControl.getInstance().init();
            TopButtonControl.getInstance();
            NewGuideControl.getInstance();
            RidePetControl.getInstance();
            TopPetControl.getInstance();
            UILoginControl.getInstance().destroy();
            RegistControl.getInstance().destroy();
            ScrollControl.scrollSWFOnly(Global.g_Stage);
            PracticeTowerControl.getInstance();
            ButtonLogModule.getInstance();
            NewStoryModule.getInstance();
            StaticModule.BackPackModule = BackpackControl.getInstance();
            StaticModule.energyUseModule = EnergyUseControl.getInstance();
            StaticModule.hintTextControl = HintTextControl.getInstance();
            StaticModule.dataBackpackControl = DataBackpackControl.getInstance();
            MapSwitchControl.getInstance().resetSceneVisible();
            AchieveControl.getInstance().showButton();
            ModuleUseMainFuncControl.getInstance();
            _loc1_ = ModuleManager.getInstance().getModule(IActivity) as IActivity;
            _loc1_.registered();
            _loc1_.isInGuide = NewGuideControl.getInstance().isInGuide();
            PKposter.getInstance().tryOpen();
            ActivityButtonContorl.getInstance().pushTeacherGiftBtn();
            LogoutTipManager.Init();
            GradualOpenModule.initGradualOpen();
            net.protocol.unifyTask.Send.requestBallData();
            KingdomSend.requestKingdomDataStatus();
            net.protocol.pass.Send.getSpecialPassInfo();
            TigerMachineModule.getInstance().requestCheskData();
            net.protocol.vip.Send.requestSpringBackData();
            ForbiddenTaskControl.getInstance();
            net.protocol.handBook.Send.requestSoulCollectInfo();
            net.protocol.handBook.Send.requestSoulHallInfo();
            net.protocol.handBook.Send.requestPassInfo();
            WeaponMaterialSend.request_get_awake_bag();
            NewTowerSend.requestNewTowerData();
            HellDoorControl.getInstance();
            KingdomTowerControl.getInstance().startCheckTime();
            GodCampControl.getInstance();
            MentalMethodSend.requestMentalMethodData();
            MentalMethodSend.requestBagData();
            MentalMethodSend.requestMaterialData();
         }
         if(!m_hasInitOnce)
         {
            net.protocol.logon.Send.joinGame(true);
            DelayManage.getInstance().doDelay(1000,requestOther);
         }
         else
         {
            net.protocol.logon.Send.joinGame(false);
         }
         net.protocol.mail.Send.getMailList();
         net.protocol.pass.Send.getPassList();
         net.protocol.soul.Send.sendReqSoulList();
         net.protocol.mallActivity.Send.requestMallActivityInfo();
         net.protocol.speedCompete.Send.requestSpeedCompeteInfo();
         net.protocol.orbment.Send.requestOrbmentTaskInfo();
         net.protocol.orbment.Send.requestSoulOrbmentStoneRecord();
         net.protocol.inviteFriends.Send.getInitPanel();
         GodCampSend.requestBarracksLocal();
         DelayManage.getInstance().doDelay(3000,GodCampSend.requestBarracksRemote);
         net.protocol.nation.Send.requestNationInvestInfo();
         net.protocol.nation.Send.requestPrivateInfo();
         net.protocol.nation.Send.requestContribute();
         net.protocol.nation.Send.requestDonateInfo();
         net.protocol.nation.Send.requestNationLastRankInfo();
         UnitedNationsModule.getInstance().requestNationRankInfo();
         UnitedNationsModule.getInstance().requestPopulationInfo();
         CatchCatCheck.getInstance();
         ExtendBagModule.getInstance().requestBagInfo();
         m_hasInitOnce = true;
         net.protocol.achieve.Send.getActList();
         AuctionSend.requestAuctionStatus();
         AuctionSend.requestShareDataList();
      }
      
      private function requestOther() : void
      {
         ActivitySend.requestData();
         net.protocol.charge.Send.sendGetChargeStatus();
         WeekRechargeSend.sendWeekChargeStatus();
         TenguCityModule.getInstance().requestMoonWarData();
         net.protocol.nation.Send.requestChargeInvestInfo();
         net.protocol.vip.Send.requestGPSurvey();
         net.protocol.newTask.Send.requestLineFinishList();
         DelayManage.getInstance().doDelay(1000,initOther);
         SocialControl.getInstance().requestAllData();
         net.protocol.achieve.Send.getPassMissData();
         SpringGPRewardControl.getInstance();
         net.protocol.adventure.Send.getAdventureList();
         PkReward2v2Control.getInstance().requestFuncData(8726);
         MallSend.requestSpecialMallData();
         SportSend.requestSportsAttendInfo();
         SportSend.requestTorchInfo();
         SportSend.requestNationScore();
         SportSend.getRewardData();
         SportSend.requestSelfScore();
         SportSend.requestStep();
         HotBloodFightSend.requestHotBloodData();
         SportSend.requestSoulStarData();
         ChiBiSend.request_campaign_data();
         SecretShopSend.request_mysterious_trader_data();
         AnimalCampSend.requestBeastBagData();
         DeityWeaponSend.requestBagData();
         PlantTreeSend.requestPlantTreeData();
         SkinReserveSend.requestOrderDiscountData();
         ActivitySend.requestTrainingCampData();
         MasterApprenticeSend.sendRelationRewardData();
         LuckySoulSend.requestData();
         LabordaySend.requestManWangCityInfo();
         HellSevenGodSend.requestAllData();
         InviteFriendsSend.requestAllData();
         DriveYearBeastSend.requestAllData();
         GoldWeaponRiseSend.requestAllData();
         ZhouYuActivitySend.requestSpecialMallData();
         FishGameSend.requestFishGameData();
         NewPlayerSaveSend.requestAllData();
         SoulStarSplendorSend.requestSoulStarSplendorData();
         SoulStarSplendorSend.requestSoulStarSplendorBagData();
         WeekActivityLimitSend.requestAllData();
         StarNightDanceSend.requestRedLineData();
         ChargeRewardSend.requestAllData();
         WuDaoSend.requestAllData();
         signalChargeSend.requestAllData();
         BookAppointPanelSend.requestAllData();
         FiverYearSend.requestAllData(0);
         FiverYearSend.requestLotteryData();
         FireWorkSend.requestAllData();
         SignGiftSend.requestAllData();
         TheRevenantSend.requestAllData();
         DrawLotsSend.requestAllData();
         DesperatePassSend.requestAllData();
         NewYear2026Send.requestAllData();
         NewYearChargeSend.requestAllData();
         XiLeYuanXiaoSend.requestAllData();
         GuardianHeartSend.requestAllData();
         CDSend.requestAllData();
         CDSend.requestData();
         AutumnHarvestFruitSend.requestAutumnHarvestFruitExchData(0);
         TaoYuanFuLiSend.requestData(0);
         SevenDaySend.requestAllData();
         AdventureContractSend.requestAllData();
         MoonReunionSend.requestAllData();
         ChangChengSend.requestAllData();
         MiZangSend.requestAllData();
         YunTaiSend.requestAllData();
         ActivitySend.requestDoubleMaterialData();
         QiHunPassSend.requestData();
         ZhenZhangLiaoSend.requestAllData();
         MasterApprenticeSend.sendGetDMsclosedMenu();
         GhostPracticeSend.requestData();
         net.protocol.godSelected.Send.requestWeaponGhostSearchData();
         if(!NewGuideControl.getInstance().isInGuide())
         {
            SportSend.requestNationCompensateData();
            AnniversaryModule.getInstance().requestAnniversaryAllInfo();
            MieMieYearSend.getPinkBagData();
            if(TopButtonControl.getInstance().openSpringBonus == true)
            {
               SignInSend.requestSignInInfo();
            }
            VeteranReturnSend.requestVeteranReturnData();
            SolaTermGiftBagSend.sendSolaTermGiftBagStatus();
            if(WeekActivityControl.getInstance().checkOpen())
            {
               WeekActivitySend.requestAllData();
            }
            else
            {
               TopButtonControl.getInstance().removeDynamicButton(1045);
            }
            if(MagicWeekActivityControl.getInstance().checkOpen())
            {
               MagicWeekActivitySend.requestAllData();
            }
            else
            {
               TopButtonControl.getInstance().removeDynamicButton(1046);
            }
            Yuandan2015Send.request_eggs_data();
            SecretTreasureControl.getInstance().m_showTip = true;
            HoroscopeControl.getInstance().m_showTip = true;
            HoroscopeSend.requestAllData();
            SoulInstallmentSend.requestSoulStagePayNormalData();
         }
      }
      
      private function initOther() : void
      {
         GameData.g_propList.getProp(12128);
         GameData.g_propList.getProp(12129);
         GameData.g_propList.getProp(12130);
         GameData.g_propList.getProp(12131);
         DinasolControl.instance.openSpringGPReward();
         net.protocol.superEvolution.Send.requestPlayerData(10014);
         net.protocol.godSelected.Send.requestWeaponGhostBag();
      }
      
      override public function onKeyDown(param1:int) : void
      {
         if(staticCFG.isStageActivate)
         {
            KeyControl.doKeyDown(param1);
            CheckHallControl.getInstance().updateLastTime();
         }
      }
      
      override public function onKeyUp(param1:int) : void
      {
         if(staticCFG.isStageActivate)
         {
            KeyControl.doKeyUp(param1);
         }
      }
      
      override public function onStageFocusActive() : void
      {
         KeyControl.doActiveStage();
         staticCFG.isStageActivate = true;
         DeactiveControl.getDeactivePanel().closeDeactivePan();
      }
      
      override public function onStageFoucsInActive() : void
      {
         KeyControl.doDeactiveStage();
         staticCFG.isStageActivate = false;
      }
      
      override public function enter() : void
      {
         super.enter();
         LoadingConf.g_advertisement = null;
         Global.g_Stage.addChildAt(Global.g_SceneManager,0);
         Global.g_SceneManager.showAllLayers();
         MapInteractiveControl.getInstance();
         SocketsBuffControl.getInstance().releaseHoldingDatas();
         LogManager.logType = 100;
         LogManager.logTimeShow = true;
         IME.enabled = false;
         StaticModule.promptControl = PromptControl.getInstance();
         StaticModule.fightLoadingControl = FightLoadingControl.getInstance();
         StaticModule.chatMessageControl = ChatMessageControl.getInstance();
         PromptControl.getInstance().resetAutoTextInitX();
         Global.g_NetEvents.addEventListener("gameKicked",onKicked);
         Global.g_NetEvents.dispatchEvent(new GameEvent("gameInit",staticCFG.g_mapID));
         Global.g_NetEvents.dispatchEvent(new GameEvent("Game_Play_Enter"));
         if(!LoadingConf.g_releaseVer || LoadingConf.g_releaseVer && Boolean(LoadingConf.g_insideVer))
         {
            DebugeManage.setFPS();
         }
         else
         {
            DebugeManage.setFPS();
            DebugeManage.setFPS();
         }
      }
      
      private function onKicked(param1:GameEvent) : void
      {
         GameStateControl.getInstance().switchState(3);
      }
      
      override public function exit() : void
      {
         Global.g_NetEvents.removeEventListener("gameKicked",onKicked);
         super.exit();
      }
   }
}

