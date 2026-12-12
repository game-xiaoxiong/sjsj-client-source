package ui.mainUI
{
   import addiction.AddictionCheck;
   import cfg.Global;
   import control.DelayManage;
   import control.HintTextControl;
   import control.MailControl;
   import control.RenderControl;
   import control.compete.CompeteModule;
   import control.data.DataActionControl;
   import control.gp.GPControl;
   import control.practiceTower.PracticeTowerControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import control.ui.SocialControl;
   import control.worldBoss.WorldBossControl;
   import cookie.CacheData;
   import data.ButtonLogCfg;
   import data.GameData;
   import data.hunterSoul.HunterDataModel;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.versionData.Version;
   import data.vip.VipEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.external.ExternalInterface;
   import flash.utils.Timer;
   import func.GeneralRanking.GeneralRankingControl;
   import func.barracks.godCamp.GodCampControl;
   import func.handBook.HandBookModule;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import func.kingdom.kingdomTower.KingdomTowerConfigData;
   import func.kingdom.kingdomTower.KingdomTowerConfigDataItem;
   import func.kingdom.kingdomTower.KingdomTowerControl;
   import func.mallActivity.MallMainViewControl;
   import func.mission.MissionModule;
   import func.specialReward.SpecialRewardControl;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.ui.SportGameItemActivity;
   import func.tiangou.TiangouModule;
   import module.ModuleManager;
   import module.StaticModule;
   import net.protocol.compete.Send;
   import newFunc.MoringStar.MoringStarContral;
   import newFunc.beastWordMap.BeastWorldControl;
   import newFunc.musicSetting.MusicSettingControl;
   import newFunc.teamHall.TeamHallControl;
   import newFunc.worldTreasure.WorldTreasureControl;
   import render.IRenderItem;
   import render.item.SceneEffect;
   import soundPlayer.BackGroundSound;
   import soundPlayer.EffectSoundControl;
   import ui.PopUpControl;
   import ui.WindowNotClose;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.chat.FunnyChatPanel;
   import ui.customerService.CustomerServiceControl;
   import ui.inviteFriends.InviteFriendsControl;
   import ui.mainUI.personPanel.NewPersonPanel;
   import ui.newGuide.GuideMcControl;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingTip;
   import ui.topButton.BottomButtonControl;
   import ui.topButton.MainButtonControl;
   import ui.topButton.TopButtonControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_playerName;
   import uiComponent.tip.F_itemTip;
   import utils.DisplayTool;
   import utils.FPS;
   import wx.core.UIComponent;
   
   public class MainUIView extends WindowNotClose
   {
      
      private var m_sym:Sprite;
      
      private var m_personPanel:MovieClip;
      
      private var m_txtName:F_playerName;
      
      private var m_personVipLevel:Sprite;
      
      private var m_scene:Sprite;
      
      private var m_btnPackage:F_button;
      
      private var m_btnTitle:F_button;
      
      private var m_btnPanel:Sprite;
      
      private var m_btnHunterSoul:SimpleButton;
      
      private var m_btnTower:SimpleButton;
      
      private var m_btnSoul:SimpleButton;
      
      private var m_btnFerry:SimpleButton;
      
      private var m_btnPK:SimpleButton;
      
      private var m_btnCity:SimpleButton;
      
      private var m_btnMall:F_button;
      
      private var m_btnRecharge:SimpleButton;
      
      private var m_btnRank:SimpleButton;
      
      private var m_btnFriend:F_button;
      
      private var m_btnGP:SimpleButton;
      
      private var m_btnMail:F_button;
      
      private var m_mailSign:MovieClip;
      
      private var m_water:MovieClip;
      
      private var m_btnMusicSet:SimpleButton;
      
      private var m_btnGoBeast:MovieClip;
      
      private var m_btnWorldTreasure:MovieClip;
      
      private var m_btnMoringStar:SimpleButton;
      
      private var m_mcGPTalk:MovieClip;
      
      public var m_characterPanel:CharacterPanel;
      
      public var m_newPersonPanel:NewPersonPanel;
      
      private var m_GMServiecBtn:F_button;
      
      private var m_GMServiecSignMC:MovieClip;
      
      private var m_GMCatBtn:SimpleButton;
      
      private var m_GMSnowBtn:SimpleButton;
      
      private var m_mcCat:MovieClip;
      
      private var m_btnSkill:F_button;
      
      private var m_btnBarracks:F_button;
      
      private var m_btnHandBook:F_button;
      
      private var m_fps:FPS;
      
      private var m_InviteFriendsBtn:SimpleButton;
      
      private var m_PKKingTip:PKKingTip;
      
      private var m_preventIndulgeClock:UIComponent;
      
      private var _funnyChatPanel:FunnyChatPanel;
      
      private var _renderVec:Vector.<IRenderItem>;
      
      private var _effectContainer:MovieClip;
      
      public function MainUIView()
      {
         super();
         layer = 4;
         isExclusive = false;
         exclusiveType = 3;
         initUI();
         pushAllMovingObjects();
         initEvent();
         initData();
      }
      
      override protected function pushAllMovingObjects() : void
      {
         super.pushAllMovingObjects();
         pushMovingObject(m_water);
         pushMovingObject(m_btnHunterSoul);
         pushMovingObject(m_btnCity);
         pushMovingObject(m_btnTower);
         pushMovingObject(m_btnSoul);
         pushMovingObject(m_btnFerry);
         pushMovingObject(m_btnPK);
         pushMovingObject(m_btnMall);
         pushMovingObject(m_btnRecharge);
         pushMovingObject(m_InviteFriendsBtn);
         pushMovingObject(m_btnGP);
      }
      
      private function initUI() : void
      {
         var _mc:MovieClip;
         var _cityHint:MovieClip;
         var pushDragon:* = function():void
         {
            Global.g_CatchItemModule.pushObjectOnContainer(3,1,m_scene,327,350,-1,this);
         };
         m_sym = Global.g_ResourcesManager.getResForDisObj("MainUI_mc") as Sprite;
         GuideMcControl.getInstance().pushMovieClip(m_sym["fla_mcGuideMc"] as MovieClip,2);
         addElement(m_sym);
         m_scene = m_sym["f_scene"];
         m_btnPanel = m_sym["f_btnPanel"];
         TiangouModule.skyChange.pushMainViewBackGround(m_scene["fla_mcBackGround"]);
         m_btnPackage = new F_button(m_btnPanel["fla_ButtonPackage"]["f_btnPackage"]);
         m_btnTitle = new F_button(m_btnPanel["fla_ButtonTitle"]["f_btnTitle"]);
         m_btnRecharge = m_btnPanel["fla_ButtonRecharge"]["f_btnRecharge"] as SimpleButton;
         m_btnRank = m_btnPanel["fla_ButtonRank"]["f_btnRank"] as SimpleButton;
         m_btnGP = m_btnPanel["fla_ButtonGP"]["f_btnGP"];
         m_btnFriend = new F_button(m_btnPanel["fla_ButtonFriend"]["f_btnFriend"]);
         m_btnSkill = new F_button(m_btnPanel["fla_ButtonSkill"]["fla_btnSkill"]);
         m_btnBarracks = new F_button(m_btnPanel["fla_ButtonBarracks"]["f_btnBarracks"]);
         m_btnHandBook = new F_button(m_btnPanel["fla_ButtonHandbook"]["fla_btnHandBook"]);
         m_btnMall = new F_button(m_btnPanel["fla_ButtonMall"]["fla_btnMall"]);
         SportGameThirdControl.getInstance().pushOuterUI(1,new SportGameItemActivity(m_scene["fla_mcSportGame"],this,0));
         SportGameThirdControl.getInstance().updateOuterUI(1);
         m_btnMusicSet = m_btnPanel["fla_btnMusicSet"];
         BackGroundSound.getInstance().openOrCloseMusic(!CacheData.getInstance().CloseSoundState);
         EffectSoundControl.getInstance().openOrCloseMusic(!CacheData.getInstance().CloseSoundEffState);
         m_water = m_scene["fla_mcWater"] as MovieClip;
         m_btnHunterSoul = m_scene["fla_ButtonHunterSoul"]["fla_btnButton"] as SimpleButton;
         m_btnTower = m_scene["fla_ButtonTower"]["fla_btnButton"] as SimpleButton;
         m_btnSoul = m_scene["fla_ButtonCatchSoul"]["fla_btnButton"] as SimpleButton;
         m_btnFerry = m_scene["fla_ButtonAdventure"]["fla_btnButton"] as SimpleButton;
         m_btnPK = m_scene["fla_ButtonPK"]["fla_btnButton"] as SimpleButton;
         m_btnCity = m_scene["fla_ButtonCity"]["fla_btnButton"] as SimpleButton;
         m_btnMoringStar = m_scene["fla_btnOpenMoringStar"] as SimpleButton;
         m_btnMoringStar.visible = false;
         m_btnGoBeast = m_scene["fla_ButtonGoBeast"];
         m_btnGoBeast.mouseEnabled = true;
         m_btnGoBeast.buttonMode = true;
         m_btnWorldTreasure = m_scene["fla_mcWorldTreasure"];
         m_btnWorldTreasure.mouseEnabled = true;
         m_btnWorldTreasure.buttonMode = true;
         BottomButtonControl.getInstance().resetPanel(m_btnPanel);
         MainButtonControl.getInstance().pushButton(0,m_scene["fla_ButtonHunterSoul"]);
         MainButtonControl.getInstance().pushButton(1,m_scene["fla_ButtonCatchSoul"]);
         MainButtonControl.getInstance().pushButton(2,m_scene["fla_ButtonAdventure"]);
         MainButtonControl.getInstance().pushButton(4,m_scene["fla_ButtonTower"]);
         MainButtonControl.getInstance().pushButton(5,m_scene["fla_ButtonPK"]);
         MainButtonControl.getInstance().pushButton(3,m_scene["fla_ButtonCity"]);
         SpecialRewardControl.getInstance().pushMovieClip(m_scene["fla_ButtonTower"]["fla_mcRewardHintPracticeTower"],2);
         SpecialRewardControl.getInstance().pushMovieClip(m_btnPanel["fla_ButtonGP"]["fla_mcRewardHintGP"],3);
         SpecialRewardControl.getInstance().pushMovieClip(m_btnPanel["fla_ButtonBarracks"]["fla_mcRewardHintBarracks"],4);
         SpecialRewardControl.getInstance().pushMovieClip(m_btnPanel["fla_ButtonMall"]["fla_mcRewardHintLottery"],39);
         if(CacheData.getInstance().getCache("HandBook") != 1)
         {
            SpecialRewardControl.getInstance().updateCount(34,1);
         }
         m_PKKingTip = new PKKingTip(m_scene["fla_ButtonPK"]["fla_mcPKKingTip"],m_btnPK);
         if(GameData.g_isClassicMode)
         {
            WorldBossControl.getInstance().setBoss(m_scene["fla_mcWorldBoss"] as MovieClip,m_scene["fla_mcTomb"] as MovieClip);
         }
         else
         {
            WorldBossControl.getInstance().getBossInfo();
         }
         if(GameData.g_isClassicMode)
         {
            m_personPanel = Global.g_ResourcesManager.getResForDisObj("SJ_MainUI_PersonPanel") as MovieClip;
            m_GMCatBtn = m_personPanel["fla_mcRoleView"]["fla_mcGMCat"]["fla_btnCat"] as SimpleButton;
            m_GMSnowBtn = m_personPanel["fla_mcRoleView"]["fla_mcGMCat"]["fla_btnSnowMan"] as SimpleButton;
            m_GMSnowBtn.visible = false;
            m_mcCat = m_personPanel["fla_mcRoleView"]["fla_mcGMCat"]["fla_mcNotice"];
            m_mcCat.visible = false;
            DisplayTool.stopMovieClip(m_mcCat);
            m_GMCatBtn.addEventListener("click",onGMSerivec);
            m_GMSnowBtn.addEventListener("click",onGMSerivec);
            m_txtName = new F_playerName(m_personPanel["f_txtName"]);
            m_txtName.showFrame = true;
            m_characterPanel = new CharacterPanel(m_personPanel);
            m_characterPanel.addChild(m_btnPanel);
            m_characterPanel.addChild(m_sym["fla_mcGuideMc"] as MovieClip);
            m_fps = new FPS(Version.getVersionStr());
            m_fps.setDelayTime(m_personPanel["fla_mcNetworkSignal"],new F_itemTip(m_personPanel["fla_mcNetworkSignal"]));
         }
         else
         {
            m_personPanel = Global.g_ResourcesManager.getResForDisObj("SJ_MainUI_NewPersonPanel") as MovieClip;
            m_txtName = new F_playerName(m_personPanel["f_txtName"]);
            m_txtName.showFrame = true;
            m_newPersonPanel = new NewPersonPanel(m_personPanel);
            m_newPersonPanel.addChild(m_btnPanel);
            m_newPersonPanel.addChild(m_sym["fla_mcGuideMc"] as MovieClip);
            m_btnMall.y = 27;
            _mc = m_btnPanel["fla_ButtonMall"]["fla_mcRewardHintLottery"];
            _mc.y += 27;
         }
         m_mcGPTalk = m_btnPanel["fla_ButtonGP"]["fla_mcGPTalk"] as MovieClip;
         m_mcGPTalk.stop();
         m_mcGPTalk.visible = false;
         m_mcGPTalk.addEventListener("click",onClickGPTalk);
         m_GMServiecSignMC = m_btnPanel["fla_mcGMSign"];
         m_GMServiecSignMC.visible = false;
         m_GMServiecSignMC.stop();
         m_GMServiecBtn = new F_button(m_btnPanel["fla_btnGMService"]);
         m_btnMail = new F_button(m_btnPanel["fla_btnMail"]);
         m_mailSign = m_btnPanel["fla_mcMailSign"];
         m_mailSign.mouseEnabled = false;
         m_btnMail.addEventListener("click",onMailBtnClick);
         Global.g_LocalEvents.addEventListener("HAS_NEW_MAIL",onHasNewMail);
         onHasNewMail(null);
         addElement(TopButtonControl.getInstance());
         onRefreshFunction(null);
         Global.g_LocalEvents.addEventListener("TASK_REFRESH_FUNCTION",onRefreshFunction);
         m_InviteFriendsBtn = m_scene["fla_InviteFriends_Button"] as SimpleButton;
         m_InviteFriendsBtn.visible = false;
         DisplayTool.stopMovieClip(m_InviteFriendsBtn);
         m_InviteFriendsBtn.addEventListener("click",onInviteFriendsInfo);
         DelayManage.getInstance().doDelay(5000,pushDragon);
         _cityHint = m_scene["fla_tipCityActivity"] as MovieClip;
         _cityHint.visible = false;
         Global.g_LocalEvents.addEventListener("UPDATE_KINGDOM_INFO",onUpdateKingdomInfo);
         initDisBtn();
         this.m_btnMail.visible = GameData.g_isClassicMode;
         this.m_btnMusicSet.visible = GameData.g_isClassicMode;
         this.m_GMServiecBtn.visible = GameData.g_isClassicMode;
      }
      
      private function onUpdateKingdomInfo(param1:LocalEvent) : void
      {
         Global.g_LocalEvents.removeEventListener("UPDATE_KINGDOM_INFO",onUpdateKingdomInfo);
         initCityRes();
      }
      
      private function initCityRes() : void
      {
         var _loc3_:Array = null;
         var _loc1_:KingdomTowerConfigDataItem = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:MovieClip = m_scene["fla_tipCityActivity"] as MovieClip;
         if(KingdomDataControl.getInstance().getBuildingData(1).level >= 10)
         {
            _loc3_ = [];
            _loc1_ = KingdomTowerConfigData.getInstance().getTodayEvent();
            if(_loc1_)
            {
               _loc4_ = KingdomTowerConfigData.getInstance().getTodayEvent().startTimeStamp;
               _loc5_ = KingdomTowerControl.getInstance().getMyEndTime();
               _loc3_.push({
                  "startTime":_loc4_ - 600,
                  "endTime":_loc4_ - 300,
                  "describe":"强敌即将攻城"
               });
               _loc3_.push({
                  "startTime":_loc4_ - 300,
                  "endTime":_loc5_,
                  "describe":"强敌攻城中"
               });
               ActivityHintManager.getInstance().pushHint(_loc2_,_loc3_);
            }
         }
         else
         {
            m_scene.removeChild(_loc2_);
         }
      }
      
      public function hasInviteFriendsInfo() : void
      {
         m_InviteFriendsBtn.visible = true;
         DisplayTool.playMovieClip(m_InviteFriendsBtn);
      }
      
      private function onInviteFriendsInfo(param1:MouseEvent) : void
      {
         m_InviteFriendsBtn.visible = false;
         DisplayTool.stopMovieClip(m_InviteFriendsBtn);
         InviteFriendsControl.getInstance().openTipPanel();
      }
      
      private function onRefreshFunction(param1:LocalEvent) : void
      {
      }
      
      public function showGPTalk(param1:int) : void
      {
         if(param1 != 0)
         {
            this.m_mcGPTalk.visible = true;
            this.m_mcGPTalk.gotoAndStop(param1);
            var _loc2_:Timer = new Timer(30000,1);
            _loc2_.start();
            _loc2_.addEventListener("timerComplete",onTimerComplete);
            return;
         }
         this.m_mcGPTalk.visible = false;
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         (param1.target as Timer).removeEventListener("timerComplete",onTimerComplete);
         (param1.target as Timer).stop();
         this.hideGPTalk();
      }
      
      private function onClickPracticeTalk(param1:MouseEvent) : void
      {
         PracticeTowerControl.getInstance().onOpenSpeed();
      }
      
      private function onClickHunterTalk(param1:MouseEvent) : void
      {
         onOpenHunterSoul(null);
      }
      
      private function onClickMallTalk(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openMallMainView();
      }
      
      private function onClickGPTalk(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("CLICK_GP_TALK"));
      }
      
      private function hideGPTalk() : void
      {
         this.m_mcGPTalk.visible = false;
      }
      
      private function initEvent() : void
      {
         m_btnPackage.addEventListener("click",onClickPackageBtn);
         m_btnTitle.addEventListener("click",onClickTitleBtn);
         m_btnRank.addEventListener("click",onClickRankBtn);
         m_btnRecharge.addEventListener("click",onClickRecharge);
         m_btnFriend.addEventListener("click",onFriendBtnClick);
         m_btnSkill.addEventListener("click",onClickSkill);
         m_btnBarracks.addEventListener("click",onClickBarracks);
         m_btnHandBook.addEventListener("click",onOpenHandBook);
         m_btnCity.addEventListener("click",onClickCity);
         m_btnHunterSoul.addEventListener("click",onOpenHunterSoul);
         m_btnTower.addEventListener("click",onTower);
         m_btnSoul.addEventListener("click",onSoul);
         m_btnMall.addEventListener("click",onMall);
         m_btnGP.addEventListener("click",onGP);
         m_btnFerry.addEventListener("click",onFerry);
         m_btnPK.addEventListener("click",onPK);
         m_btnMusicSet.addEventListener("click",onMusicSetClick);
         m_btnGoBeast.addEventListener("click",onMusicGoBeast);
         m_btnWorldTreasure.addEventListener("click",onWorldTreasure);
         m_btnMoringStar.addEventListener("click",onMoringStar);
         m_GMServiecBtn.addEventListener("click",onGMSerivec);
         Global.g_LocalEvents.addEventListener("VIP_STATUS_CHANGED",onVipStatusChanged);
         if(MainUIContorl.getInstance().hasGMSign)
         {
            hasGMInfo();
         }
         if(MainUIContorl.getInstance().hasInviteFrindsSign)
         {
            hasInviteFriendsInfo();
         }
      }
      
      private function onOpenHandBook(param1:MouseEvent) : void
      {
         HandBookModule.getInstance().openPanel();
      }
      
      private function onClickCity(param1:MouseEvent) : void
      {
         KingdomModule.getInstance().openPanel();
      }
      
      private function onClickBarracks(param1:MouseEvent) : void
      {
         GodCampControl.getInstance().openCurrentPanel();
      }
      
      private function onClickSkill(param1:MouseEvent) : void
      {
         ModuleManager.getInstance().openPanel(StaticModule.name_SkillLearn);
      }
      
      private function onGMSerivec(param1:MouseEvent) : void
      {
         m_GMServiecSignMC.visible = false;
         m_GMServiecSignMC.stop();
         if(m_mcCat)
         {
            m_mcCat.visible = false;
            DisplayTool.stopMovieClip(m_mcCat);
         }
         CustomerServiceControl.getInstance().openPanel();
      }
      
      private function onMusicSetClick(param1:MouseEvent) : void
      {
         MusicSettingControl.getInstance().openPanel();
      }
      
      private function onMoringStar(param1:MouseEvent) : void
      {
         MoringStarContral.getInstance().openPanel();
      }
      
      private function onMusicGoBeast(param1:MouseEvent) : void
      {
         BeastWorldControl.getInstance().openPanel();
      }
      
      private function onWorldTreasure(param1:MouseEvent) : void
      {
         WorldTreasureControl.getInstance().openPanel();
      }
      
      public function getBackpackBtn() : SimpleButton
      {
         return m_btnPackage.button;
      }
      
      private function onVipStatusChanged(param1:LocalEvent) : void
      {
         initData();
      }
      
      private function initData() : void
      {
         m_txtName.update(GameData.me);
      }
      
      private function onHasNewMail(param1:LocalEvent) : void
      {
         var _loc2_:int = MailControl.getInstance().getNewMailStatus();
         if(_loc2_ == 1)
         {
            m_mailSign.visible = false;
         }
         else
         {
            m_mailSign.visible = Boolean(GameData.g_isClassicMode);
         }
      }
      
      private function onMailBtnClick(param1:MouseEvent) : void
      {
         MailControl.getInstance().openMailBox_request();
      }
      
      private function onClickPackageBtn(param1:MouseEvent) : void
      {
         StaticModule.BackPackModule.openOrClosePanel();
      }
      
      private function onClickTitleBtn(param1:MouseEvent) : void
      {
         TeamHallControl.getInstance().openTeamHall();
      }
      
      private function onClickRankBtn(param1:MouseEvent) : void
      {
         GeneralRankingControl.getInstance().openPanel();
      }
      
      private function onClickRecharge(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Charge_MainUI]));
         AddictionCheck.showPayViewCheck();
      }
      
      private function onClickSuperG(param1:MouseEvent) : void
      {
         GPControl.getInstance().openPanel();
      }
      
      private function onClickTask(param1:MouseEvent) : void
      {
      }
      
      private function onMall(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openMallMainView();
      }
      
      public function onPK(param1:MouseEvent) : void
      {
         var _loc2_:int = int(SoulModel.getInstance().getCurSoulId());
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(_loc2_);
         if(_loc3_.ball.stagePayOver || Boolean(_loc3_.ball.veteranOver))
         {
            PromptControl.getInstance().autoDestroyText("出战武魂已过期");
            return;
         }
         if(RoomControl.getInstance().open1V1Room())
         {
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.PK]));
         }
      }
      
      public function onFerry(param1:MouseEvent = null) : void
      {
         if(!MissionModule.getInstance().getFunctionOpen(1))
         {
            MissionModule.getInstance().showFunctionHint(1);
            if(RoomControl.getInstance().passRoomList)
            {
               RoomControl.getInstance().passRoomList.hide();
            }
            return;
         }
         if(GameData.me.level < 5)
         {
            HintTextControl.getInstance().showMsgById(1610,enterAdventureMap);
            return;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.Ferry]));
         AdventureMapContorl.getInstance().openOrClosePanel();
      }
      
      private function enterAdventureMap() : void
      {
         AdventureMapContorl.getInstance().openOrClosePanel();
      }
      
      private function onGP(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.GP]));
         GPControl.getInstance().openPanel();
      }
      
      private function onFriendBtnClick(param1:MouseEvent) : void
      {
         SocialControl.getInstance().openOrCloseSocialPanel();
      }
      
      private function onOpenHunterSoul(param1:MouseEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         if(GameData.me.slotID == 0)
         {
            _loc2_ = new PromptMsgCanCallBack("需要有武魂出战方能进入战魂殿。","提示",3,null);
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.HunterSoul]));
         HunterDataModel.getInstance().selectedPalaceID = 0;
         ModuleManager.getInstance().openPanel(StaticModule.name_HunterSoul);
         if(GameData.me.maxSoulLevel > 30)
         {
            MissionModule.getInstance().openOrCloseTaskList(false);
         }
      }
      
      private function closeMainUI() : void
      {
         m_scene.visible = false;
         m_personPanel.visible = false;
      }
      
      public function showOrHidenScene(param1:Boolean) : void
      {
         m_scene.visible = param1;
      }
      
      public function updateCharacterPanel(param1:Boolean) : void
      {
         if(this.m_characterPanel)
         {
            this.m_characterPanel.updateBtnStatus(param1);
         }
      }
      
      private function onTower(param1:MouseEvent) : void
      {
         var _loc2_:int = int(SoulModel.getInstance().getCurSoulId());
         var _loc3_:SoulSlotData = SoulModel.getInstance().getSoul(_loc2_);
         if(_loc3_.ball.stagePayOver || Boolean(_loc3_.ball.veteranOver))
         {
            PromptControl.getInstance().autoDestroyText("出战武魂已过期");
            return;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.PracticeTower]));
         PracticeTowerControl.getInstance().openPanel();
      }
      
      private function onSoul(param1:MouseEvent) : void
      {
         var _loc2_:PromptMsgCanCallBack = null;
         if(GameData.me.slotID == 0)
         {
            _loc2_ = new PromptMsgCanCallBack("需要有武魂出战方能进入猎魂殿。","提示",3,null);
            PromptWindowControl.getInstance().prompt(_loc2_);
            return;
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("SYS_MARK_BUTTON_CLICK",[ButtonLogCfg.CatchSoul]));
         ModuleManager.getInstance().openOrClosePanel(StaticModule.name_SoulPalace);
      }
      
      private function onFavorite(param1:MouseEvent) : void
      {
         if(!ExternalInterface.available)
         {
            return;
         }
         ExternalInterface.call("function addFavorxxoo(){try{if(document.all){window.external.addFavorite(\'http://sjsj.4399.com/\',\'神将世界\');}else if(window.sidebar){window.sidebar.addPanel(\'神将世界\',\'http://sjsj.4399.com/\',\'\');}else if(window.opera && window.print){ alert(\'请按Ctrl键 + D， 将神将世界添加到收藏夹\');}else{ alert(\'请按Ctrl键 + D， 将神将世界添加到收藏夹\'); }}catch(e){alert(\'未知浏览器，请手动添加到收藏夹^o^\');}}");
      }
      
      public function get btnHunterSoul() : SimpleButton
      {
         return this.m_btnHunterSoul;
      }
      
      public function get btnSoul() : SimpleButton
      {
         return this.m_btnSoul;
      }
      
      public function get btnAdventure() : SimpleButton
      {
         return this.m_btnFerry;
      }
      
      public function hasGMInfo() : void
      {
         m_GMServiecSignMC.play();
         m_GMServiecSignMC.visible = Boolean(GameData.g_isClassicMode);
         if(m_mcCat)
         {
            m_mcCat.visible = Boolean(GameData.g_isClassicMode);
            DisplayTool.playMovieClip(m_mcCat);
         }
      }
      
      public function onDuelOpenPK(param1:int) : void
      {
         if(!MissionModule.getInstance().getFunctionOpen(3))
         {
            MissionModule.getInstance().showFunctionHint(3);
            return;
         }
         Send.requestIsCompeteOpen();
         if(!CompeteModule.getInstance().isPKOpen)
         {
            CompeteModule.getInstance().announcePKOpen();
            return;
         }
         RoomControl.getInstance().openHallPanel(11,true);
      }
      
      public function addPreventIndulgeClock(param1:UIComponent) : void
      {
         if(!this.m_preventIndulgeClock)
         {
            if(this.m_characterPanel)
            {
               this.m_preventIndulgeClock = param1;
               this.m_characterPanel.addChild(this.m_preventIndulgeClock);
               m_preventIndulgeClock.x = 320;
               m_preventIndulgeClock.y = 540;
            }
         }
      }
      
      public function removePreventIndulgeClock() : void
      {
         if(this.m_preventIndulgeClock && this.m_preventIndulgeClock.parent)
         {
            this.m_preventIndulgeClock.parent.removeChild(this.m_preventIndulgeClock);
            m_preventIndulgeClock = null;
         }
      }
      
      public function changeGMButton(param1:int) : void
      {
         if(this.m_GMCatBtn)
         {
            if(param1 == 0)
            {
               this.m_GMSnowBtn.visible = false;
               this.m_GMCatBtn.visible = true;
            }
            else
            {
               this.m_GMSnowBtn.visible = true;
               this.m_GMCatBtn.visible = false;
            }
         }
      }
      
      public function addChatPanel(param1:UIComponent) : void
      {
         if(GameData.g_isClassicMode)
         {
            param1.y = 0;
            this.m_characterPanel.addChatUI(param1);
         }
         else
         {
            param1.y = 379;
            this.m_newPersonPanel.addChild(param1);
         }
      }
      
      public function showFunnyPanel(param1:String, param2:int = 0) : void
      {
         if(!_funnyChatPanel)
         {
            _funnyChatPanel = new FunnyChatPanel();
         }
         if(GameData.g_isClassicMode)
         {
            _funnyChatPanel.x = 292;
            _funnyChatPanel.y = 182;
         }
         else
         {
            _funnyChatPanel.x = 286;
            _funnyChatPanel.y = 192;
         }
         Global.g_SceneManager.addChildToScene(_funnyChatPanel,10);
         _funnyChatPanel.update(param1,param2);
      }
      
      public function hideFunnyPanel() : void
      {
         if(_funnyChatPanel && _funnyChatPanel.parent)
         {
            _funnyChatPanel.parent.removeChild(_funnyChatPanel);
         }
      }
      
      public function addGuideMask(param1:Sprite) : void
      {
         if(this.m_newPersonPanel)
         {
            this.m_newPersonPanel.addChild(param1);
         }
      }
      
      public function switchChatPanel(param1:UIComponent) : void
      {
         if(param1.parent)
         {
            param1.parent.removeChild(param1);
         }
         this.addChatPanel(param1);
      }
      
      public function switchCharacterPanel() : void
      {
      }
      
      override public function set visible(param1:Boolean) : void
      {
         super.visible = param1;
         if(param1)
         {
            if(GameData.g_isClassicMode)
            {
               PopUpControl.addPopUp(m_characterPanel);
            }
            else
            {
               PopUpControl.addPopUp(this.m_newPersonPanel);
            }
         }
         else if(GameData.g_isClassicMode)
         {
            PopUpControl.removePopUp(m_characterPanel);
         }
         else
         {
            PopUpControl.removePopUp(this.m_newPersonPanel);
         }
         TopButtonControl.getInstance().setVisible(param1);
      }
      
      private function initDisBtn() : void
      {
         var _loc1_:MovieClip = Global.g_ResourcesManager.getResForDisObj("Fla_RewardHint_Mc") as MovieClip;
         _loc1_.x = m_btnMall.x + 60;
         _loc1_.y = m_btnMall.y;
         m_btnPanel.addChild(_loc1_);
         SpecialRewardControl.getInstance().pushMovieClip(_loc1_,28);
         _loc1_.addEventListener("click",onClickSign);
      }
      
      private function onClickSign(param1:MouseEvent) : void
      {
         MallMainViewControl.getInstance().openToTab(5,1);
      }
      
      public function addRedPacketEffect() : void
      {
         var _loc2_:IRenderItem = null;
         var _loc1_:int = 0;
         this.addEffectContainer();
         _renderVec = new Vector.<IRenderItem>();
         _loc1_ = 0;
         while(_loc1_ < 4)
         {
            _loc2_ = new SceneEffect(Global.g_ResourcesManager,DataActionControl.getInstance(),60002);
            RenderControl.getInstance().addItem(_loc2_);
            _loc2_.x = 230 * _loc1_ - 30;
            _loc2_.y = 320;
            _effectContainer.addChild(_loc2_);
            _renderVec.push(_loc2_);
            _loc1_++;
         }
      }
      
      private function addEffectContainer() : void
      {
         if(!_effectContainer)
         {
            _effectContainer = new MovieClip();
            _effectContainer.x = 200;
            _effectContainer.y = 200;
            _effectContainer.mouseChildren = false;
            _effectContainer.mouseEnabled = false;
            if(!GameData.g_isClassicMode)
            {
               this.addChildAt(_effectContainer,0);
            }
            else
            {
               this.addChild(_effectContainer);
            }
         }
      }
      
      public function addGiveGiftEffect() : void
      {
         var _loc1_:IRenderItem = null;
         this.addEffectContainer();
         _loc1_ = new SceneEffect(Global.g_ResourcesManager,DataActionControl.getInstance(),60003);
         RenderControl.getInstance().addItem(_loc1_);
         _loc1_.x = 335;
         _loc1_.y = 160;
         _effectContainer.addChild(_loc1_);
      }
      
      public function removeRedPacketEffect() : void
      {
         var _loc2_:IRenderItem = null;
         var _loc1_:int = 0;
         if(_renderVec)
         {
            _loc1_ = 0;
            while(_loc1_ < _renderVec.length)
            {
               _loc2_ = _renderVec[_loc1_];
               if(_loc2_)
               {
                  RenderControl.getInstance().removeItem(_loc2_);
                  _effectContainer.removeChild(_loc2_);
                  _loc2_.destroy();
               }
               _loc1_++;
            }
            _renderVec = null;
         }
      }
   }
}

