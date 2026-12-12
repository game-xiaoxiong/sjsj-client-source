package ui.profile
{
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.staticCFG;
   import control.compete.CompeteModule;
   import control.room.PKInviteControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.IroleData;
   import data.MonsterData;
   import data.PlayerData;
   import data.RoleData;
   import flash.display.Sprite;
   import func.PKRace.PKRaceControl;
   import func.PKRace.PKRaceWarSoulPanel;
   import func.changesoul.ChangeSoulControl;
   import func.changesoul.ChangeSoulPanel;
   import func.changesoul.ChiBiSoulPanel;
   import newFunc.fairRace.FairRaceControl;
   import newFunc.fairRace.PKFairRaceSoulPanel;
   import newFunc.thousandTower.ThousandTowerControl;
   import ui.movetostop.MoveToStopControll;
   import ui.profile.pk2v2.PK2v2View;
   import ui.profile.pk3v3.PK3v3View;
   import ui.shortcut.ShortcutControl;
   import ui.story.NewStoryDataControl;
   import utils.DisplayTool;
   import utils.HashMap;
   
   public class RoleInfoManager
   {
      
      private static var m_hasInit:Boolean;
      
      private static var m_profileLayer:Sprite;
      
      private static var m_mobileLayer:Sprite;
      
      private static var m_emojiLayer:Sprite;
      
      private static var s_selfProfile:RoleProfile;
      
      private static var s_roleProfile:OtherProfile;
      
      private static var s_pkView:PKView;
      
      private static var m_careerList:HashMap;
      
      private static var m_mapList:HashMap;
      
      private static var m_mapTeamList:HashMap;
      
      private static var m_passRoomMateVec:Vector.<PassRoomMateProfile>;
      
      private static var m_changesoul:ChangeSoulPanel;
      
      private static var m_leftFairRaceSoul:PKFairRaceSoulPanel;
      
      private static var m_rightFairRaceSoul:PKFairRaceSoulPanel;
      
      private static var m_leftWarSoul:PKRaceWarSoulPanel;
      
      private static var m_rightWarSoul:PKRaceWarSoulPanel;
      
      private static var m_chiBiSoul:ChiBiSoulPanel;
      
      private static var m_pk2v2View:PK2v2View;
      
      private static var m_pk3v3View:PK3v3View;
      
      private static var m_rockingBar:RockingBar;
      
      private static var m_attackPanel:AttackPanel;
      
      private static var m_emojiPanel:EmojiPanel;
      
      public function RoleInfoManager()
      {
         super();
      }
      
      public static function updateRole(param1:RoleData, param2:Boolean = false) : void
      {
         if(!param1)
         {
            return;
         }
         if(m_rockingBar)
         {
            m_rockingBar.showBtn();
         }
         if(!m_hasInit)
         {
            if(initProfiles() == false)
            {
               return;
            }
         }
         if(param1.HP < 0)
         {
            param1.HP = 0;
         }
         if(param1 is MonsterData)
         {
            if((param1 as MonsterData).masterId != 0)
            {
               return;
            }
         }
         switch(int(staticCFG.currentFightArea) - 1)
         {
            case 0:
            case 12:
               s_pkView.update(param1);
               if(param1.id == GameData.g_id)
               {
                  s_selfProfile.update(param1);
               }
               break;
            case 1:
               s_pkView.update(param1);
               if(param1.id == GameData.g_id)
               {
                  s_selfProfile.update(param1);
               }
               break;
            case 2:
               if(param1.id > 0 && param1.id != GameData.g_id)
               {
                  updateRoleInfo(param1,param2);
               }
               else
               {
                  s_pkView.update(param1);
               }
               if(param1.id == GameData.g_id)
               {
                  s_selfProfile.update(param1);
               }
               break;
            case 3:
               updateRoleInfo(param1,param2);
               break;
            case 4:
               updateRoleInfo(param1,param2);
               break;
            case 6:
            case 7:
            case 8:
            case 9:
               updateRoleInfo(param1,param2);
               break;
            case 10:
               m_pk2v2View.update(param1);
               if(param1.id == GameData.g_id)
               {
                  s_selfProfile.update(param1);
               }
               break;
            case 11:
               if(param1.id < 0)
               {
                  m_pk3v3View.update(param1);
               }
               if(param1.id == GameData.g_id)
               {
                  s_selfProfile.update(param1);
               }
         }
      }
      
      public static function updateShieldInfo(param1:int, param2:Array) : void
      {
         switch(int(staticCFG.currentFightArea) - 1)
         {
            case 0:
            case 1:
            case 12:
               s_pkView.updateShield(param1,param2);
         }
      }
      
      private static function updateRoleInfo(param1:RoleData, param2:Boolean = false) : void
      {
         RoomControl.getInstance().updateMenberProfile(param1);
         if(param1.id == GameData.g_id)
         {
            updateMineProfile();
            ShortcutControl.getInstance().updateExp();
            return;
         }
         if(param2)
         {
            updateOtherProfile(param1);
         }
         else if(param1.id == otherRoleID || otherRoleID == 0 && param1.id < 0)
         {
            updateOtherProfile(param1);
         }
      }
      
      public static function onSwitchMap() : void
      {
         if(staticCFG.GameArea != 1)
         {
            s_roleProfile.onSwitchMap();
         }
         updateRole(GameData.me);
      }
      
      public static function onMonsterEnter(param1:RoleData) : void
      {
         switch(int(staticCFG.currentFightArea) - 1)
         {
            case 0:
            case 1:
               break;
            case 2:
               updateRole(param1);
               break;
            case 3:
            case 7:
         }
      }
      
      public static function initProfiles() : Boolean
      {
         m_mobileLayer = new Sprite();
         if(LoadingConf.g_isMobile)
         {
            if(!m_rockingBar)
            {
               m_rockingBar = new RockingBar();
               m_rockingBar.x = 80;
               m_rockingBar.y = 250;
               m_mobileLayer.addChild(m_rockingBar);
               if(!GameData.g_isClassicMode)
               {
                  Global.g_SceneManager.addChildToScene(m_mobileLayer,4);
               }
            }
         }
         if(!m_emojiPanel)
         {
            m_emojiPanel = new EmojiPanel();
            m_emojiPanel.visible = false;
            m_emojiPanel.x = 388;
            m_emojiPanel.y = 390;
            m_emojiLayer = new Sprite();
            m_emojiLayer.addChild(m_emojiPanel);
            Global.g_SceneManager.addChildToScene(m_emojiLayer,7);
         }
         if(staticCFG.GameArea == 1)
         {
            return false;
         }
         m_hasInit = true;
         s_selfProfile = new RoleProfile();
         s_selfProfile.x = 166;
         s_selfProfile.y = 443;
         s_roleProfile = new OtherProfile();
         s_roleProfile.x = 10;
         s_roleProfile.y = 10;
         s_pkView = new PKView();
         m_passRoomMateVec = new Vector.<PassRoomMateProfile>();
         var _loc1_:PassRoomMateProfile = new PassRoomMateProfile();
         _loc1_.x = 820;
         _loc1_.y = 474;
         m_passRoomMateVec.push(_loc1_);
         _loc1_ = new PassRoomMateProfile();
         _loc1_.x = 820;
         _loc1_.y = 389;
         m_passRoomMateVec.push(_loc1_);
         m_pk2v2View = new PK2v2View();
         m_pk3v3View = new PK3v3View();
         m_profileLayer = new Sprite();
         m_profileLayer.addChild(s_selfProfile);
         m_profileLayer.addChild(s_roleProfile);
         m_profileLayer.addChild(s_pkView);
         m_profileLayer.addChild(m_pk2v2View);
         m_profileLayer.addChild(m_pk3v3View);
         m_profileLayer.addChild(m_passRoomMateVec[0]);
         m_profileLayer.addChild(m_passRoomMateVec[1]);
         m_changesoul = ChangeSoulControl.getInstance().m_changesoul;
         m_changesoul.setEnable(false);
         m_chiBiSoul = ChangeSoulControl.getInstance().m_chiBiSoul;
         m_profileLayer.addChild(m_changesoul);
         m_chiBiSoul.setEnable(false);
         m_profileLayer.addChild(m_chiBiSoul);
         FightUIControl.getInstance().resetParent(m_profileLayer);
         PKRaceControl.getInstance().initSoulPanel();
         m_leftWarSoul = PKRaceControl.getInstance().leftWarSoulPanel;
         m_leftWarSoul.setEnable(false);
         m_rightWarSoul = PKRaceControl.getInstance().rightWarSoulPanel;
         m_rightWarSoul.setEnable(false);
         m_profileLayer.addChild(m_leftWarSoul);
         m_profileLayer.addChild(m_rightWarSoul);
         FairRaceControl.getInstance().initFairRaceSoulPanel();
         m_leftFairRaceSoul = FairRaceControl.getInstance().leftFairRaceSoulPanel;
         m_leftFairRaceSoul.setEnable(false);
         m_rightFairRaceSoul = FairRaceControl.getInstance().rightFairRaceSoulPanel;
         m_rightFairRaceSoul.setEnable(false);
         m_profileLayer.addChild(m_leftFairRaceSoul);
         m_profileLayer.addChild(m_rightFairRaceSoul);
         if(LoadingConf.g_isMobile)
         {
            if(!m_attackPanel)
            {
               m_attackPanel = new AttackPanel();
               m_attackPanel.x = 680;
               m_attackPanel.y = 80;
               m_mobileLayer.addChild(m_attackPanel);
            }
         }
         return true;
      }
      
      public static function showRockingBar(param1:Boolean = false) : void
      {
         if(m_rockingBar)
         {
            m_rockingBar.visible = !NewStoryDataControl.getInstance().playStory && !checkShowAudience();
            if(m_attackPanel)
            {
               m_attackPanel.visible = !NewStoryDataControl.getInstance().playStory && !checkShowAudience();
            }
            showAMP();
         }
      }
      
      private static function checkShowAudience() : Boolean
      {
         return PKInviteControl.getInstance().isAudienceOpen && RoomControl.getInstance().isShowAudience() && GameData.me.siteType == 1;
      }
      
      public static function updateSkillBtnStatus() : void
      {
         if(m_attackPanel)
         {
            m_attackPanel.onLoop(null);
         }
      }
      
      public static function showEmojiPanel(param1:Boolean = false) : void
      {
         if(m_emojiPanel)
         {
            if(GameData.g_isClassicMode && Boolean(staticCFG.isHideScene()))
            {
               m_emojiPanel.visible = false;
            }
            else
            {
               m_emojiPanel.visible = param1;
               if(param1)
               {
                  m_emojiPanel.setEmojiList();
               }
            }
         }
      }
      
      public static function checkShowEmoji() : Boolean
      {
         if(m_emojiPanel)
         {
            return m_emojiPanel.visible;
         }
         return false;
      }
      
      public static function showTempSkill(param1:Boolean = false) : Boolean
      {
         if(m_attackPanel)
         {
            m_attackPanel.showTempSkill(param1);
         }
         return undefined;
      }
      
      public static function showAMP() : void
      {
         if(m_attackPanel)
         {
            m_attackPanel.showAMP();
         }
      }
      
      public static function updatePKProfile(param1:IroleData) : void
      {
         if(param1.id == GameData.g_id)
         {
            updateMineProfile();
         }
      }
      
      public static function updatePassRoomMateProfile(param1:int, param2:RoleData) : void
      {
         if(staticCFG.currentFightArea == 11 || staticCFG.currentFightArea == 12 || RoomControl.getInstance().isShowAudience() || MoveToStopControll.instance.isMoveToStopPass)
         {
            return;
         }
         if(param2)
         {
            trace("刷新玩家【" + (param2 as PlayerData).name + "】的队友信息");
         }
         m_passRoomMateVec[param1 - 1].update(param2);
      }
      
      public static function setPassRoomMateProfileVisible(param1:Boolean) : void
      {
         if(param1)
         {
            m_passRoomMateVec[0].update(null);
            m_passRoomMateVec[1].update(null);
         }
         else
         {
            m_passRoomMateVec[0].update(null);
            m_passRoomMateVec[1].update(null);
         }
      }
      
      public static function showPKProfile() : void
      {
      }
      
      public static function HidePKProfile() : void
      {
      }
      
      public static function resetPKRoleData(param1:int, param2:int) : void
      {
      }
      
      public static function updateMineAttr() : void
      {
         updateRole(GameData.me);
         ShortcutControl.getInstance().updateExp();
      }
      
      private static function updateMineProfile() : void
      {
         s_selfProfile.update(GameData.me);
      }
      
      public static function updataRoleBuff(param1:RoleData) : void
      {
         if(param1.id == GameData.g_id && s_selfProfile)
         {
            s_selfProfile.updateBuffs();
         }
      }
      
      private static function updateOtherProfile(param1:RoleData) : void
      {
         s_roleProfile.update(param1);
      }
      
      private static function get otherRoleID() : int
      {
         if(s_roleProfile && s_roleProfile.visible)
         {
            return s_roleProfile.getProfileID();
         }
         return 0;
      }
      
      public static function setProfileVisible(param1:Boolean) : void
      {
         FightUIControl.getInstance().setProfileVisible(param1);
         if(param1)
         {
            resetProfileVisible();
            showRockingBar(true);
            Global.g_SceneManager.addChildToScene(m_profileLayer,7);
         }
         else
         {
            if(s_pkView)
            {
               s_pkView.visible = false;
               setPlayerHeadVisible(false);
               s_roleProfile.visible = false;
               m_pk2v2View.visible = false;
               m_pk3v3View.visible = false;
            }
            if(GameData.g_isClassicMode)
            {
               if(staticCFG.isHideScene())
               {
                  DisplayTool.removeFromStage(m_mobileLayer);
               }
            }
            DisplayTool.removeFromStage(m_profileLayer);
            NewStoryDataControl.getInstance().playStory = false;
         }
         showMobileRockingBar();
      }
      
      private static function showMobileRockingBar() : void
      {
         if(GameData.g_isClassicMode)
         {
            if(m_attackPanel)
            {
               if(staticCFG.isCommonArea())
               {
                  m_rockingBar.x = 280;
               }
               else
               {
                  m_rockingBar.x = 80;
               }
               m_mobileLayer.addChild(m_rockingBar);
               if(staticCFG.isCommonArea() || Boolean(staticCFG.isHideScene()))
               {
                  m_rockingBar.showChatBtn();
                  m_attackPanel.visible = false;
               }
               else
               {
                  m_rockingBar.showChatBtn(true);
                  m_attackPanel.visible = true;
                  if(!m_mobileLayer.parent)
                  {
                     Global.g_SceneManager.addChildToScene(m_mobileLayer,8);
                  }
               }
            }
         }
         else if(m_rockingBar)
         {
            if(staticCFG.isCommonArea() || Boolean(staticCFG.isHideScene()))
            {
               m_rockingBar.y = 170;
               m_rockingBar.showChatBtn();
               if(m_attackPanel)
               {
                  m_attackPanel.visible = false;
               }
            }
            else
            {
               m_rockingBar.y = 260;
               m_rockingBar.showChatBtn(true);
               if(m_attackPanel)
               {
                  m_attackPanel.visible = true;
                  if(!m_mobileLayer.parent)
                  {
                     Global.g_SceneManager.addChildToScene(m_mobileLayer,8);
                  }
               }
            }
            m_rockingBar.showBtn();
         }
      }
      
      private static function resetProfileVisible() : void
      {
         if(staticCFG.isHideScene())
         {
            DisplayTool.removeFromStage(m_profileLayer);
            if(GameData.g_isClassicMode)
            {
               DisplayTool.removeFromStage(m_mobileLayer);
            }
            return;
         }
         if(!m_hasInit)
         {
            if(initProfiles() == false)
            {
               return;
            }
         }
         s_roleProfile.visible = false;
         s_pkView.visible = false;
         m_pk2v2View.visible = false;
         m_pk3v3View.visible = false;
         if(GameData.me.siteType == 1 && RoomControl.getInstance().isShowAudience() || MoveToStopControll.instance.isMoveToStopPass)
         {
            setPlayerHeadVisible(false);
         }
         else
         {
            setPlayerHeadVisible(true);
         }
         s_selfProfile.setHPView(false);
         setPassRoomMateProfileVisible(false);
         switch(int(staticCFG.currentFightArea) - 1)
         {
            case 0:
            case 12:
               s_pkView.visible = true;
               switch(CompeteModule.getInstance().checkPosition())
               {
                  case 0:
                     s_pkView.setMode(2);
                     s_selfProfile.setHPView(true);
                     break;
                  case 1:
                     s_pkView.setMode(3);
                     s_selfProfile.setHPView(true);
                     break;
                  case 2:
                     s_pkView.setMode(4);
               }
               break;
            case 1:
               s_pkView.visible = true;
               if(CompeteModule.getInstance().checkPosition() == 0)
               {
                  s_pkView.setMode(2);
               }
               else if(CompeteModule.getInstance().checkPosition() == 1)
               {
                  s_pkView.setMode(3);
               }
               break;
            case 2:
               s_selfProfile.setHPView(true);
               s_pkView.visible = true;
               s_pkView.setMode(1);
               break;
            case 3:
               s_roleProfile.visible = true;
               s_selfProfile.setHPView(true);
               break;
            case 4:
               s_roleProfile.visible = true;
               s_selfProfile.setHPView(true);
               setPassRoomMateProfileVisible(true);
               break;
            case 6:
            case 8:
            case 9:
               s_roleProfile.visible = true;
               s_selfProfile.setHPView(true);
               setPassRoomMateProfileVisible(true);
               break;
            case 7:
               s_roleProfile.visible = true;
               s_selfProfile.setHPView(true);
               break;
            case 10:
               m_pk2v2View.visible = true;
               if(CompeteModule.getInstance().checkPosition() == 0)
               {
                  m_pk2v2View.setMode(2);
               }
               else if(CompeteModule.getInstance().checkPosition() == 1)
               {
                  m_pk2v2View.setMode(3);
               }
               s_selfProfile.setHPView(true);
               break;
            case 11:
               m_pk3v3View.visible = true;
               s_selfProfile.setHPView(true);
         }
         if(s_pkView && s_pkView.visible)
         {
            s_selfProfile.showPeerlessCtrl = false;
         }
         else if(s_selfProfile.visible)
         {
            if(ThousandTowerControl.getInstance().checkThousandTowerIsPop() || RoomControl.getInstance().stateData.roomType != 181082)
            {
               s_selfProfile.showPeerlessCtrl = false;
            }
            else
            {
               s_selfProfile.showPeerlessCtrl = true;
            }
         }
      }
      
      public static function setPKCountDown(param1:int) : void
      {
         if(s_pkView)
         {
            s_pkView.setCountDown(param1);
         }
      }
      
      public static function startPKCountDown(param1:int) : void
      {
         if(s_pkView)
         {
            s_pkView.startCountDown(param1);
         }
      }
      
      public static function setBalanceSoulArr(param1:int, param2:Array, param3:Array, param4:Array, param5:Array) : void
      {
         FairRaceControl.getInstance().setFairRaceRoundIndex(param1);
         FairRaceControl.getInstance().setLeftFairRaceSoulList(param2,param3);
         FairRaceControl.getInstance().setRightFairRaceSoulList(param4,param5);
      }
      
      public static function setWarSoulIndex(param1:int, param2:int) : void
      {
         if(s_pkView)
         {
            s_pkView.setWarSoulIndex(param1,param2);
         }
      }
      
      public static function stopPKCountDown() : void
      {
         if(s_pkView)
         {
            s_pkView.stopCountDown();
         }
      }
      
      public static function startPK2CountDown(param1:int) : void
      {
         switch(int(staticCFG.currentFightArea) - 11)
         {
            case 0:
               if(m_pk2v2View)
               {
                  m_pk2v2View.startCountDown(param1);
               }
               break;
            case 1:
               if(m_pk3v3View)
               {
                  m_pk3v3View.startCountDown(param1);
               }
         }
      }
      
      public static function resetRolePos(param1:Array) : void
      {
         if(m_pk2v2View)
         {
            m_pk2v2View.resetRolePos(param1);
         }
      }
      
      public static function stopPK2CountDown() : void
      {
         switch(int(staticCFG.currentFightArea) - 11)
         {
            case 0:
               if(m_pk2v2View)
               {
                  m_pk2v2View.stopCountDown();
               }
               break;
            case 1:
               if(m_pk3v3View)
               {
                  m_pk3v3View.stopCountDown();
               }
         }
      }
      
      public static function setCompeteCount_StaticPos(param1:int, param2:int) : void
      {
         if(s_pkView)
         {
            s_pkView.setCompeteCount_StaticPos(param1,param2);
         }
      }
      
      public static function setCompeteCount(param1:int, param2:int) : void
      {
         if(s_pkView)
         {
            s_pkView.setCompeteCount(param1,param2);
         }
      }
      
      public static function setHPViewVisible(param1:Boolean) : void
      {
         if(s_selfProfile)
         {
            s_selfProfile.setHPView(param1);
         }
      }
      
      public static function updateOtherOrbmentInfo(param1:PlayerData) : void
      {
         if(staticCFG.isPkMode)
         {
            s_pkView.updateOtherOrbment(param1);
         }
      }
      
      public static function setPK2Count(param1:Array) : void
      {
         if(m_pk2v2View)
         {
            m_pk2v2View.setWinCount(param1);
         }
      }
      
      public static function setPlayerHeadVisible(param1:Boolean) : void
      {
         if(s_selfProfile)
         {
            s_selfProfile.visible = param1;
         }
         isShowMeImage();
      }
      
      public static function isShowMeImage() : void
      {
         if(s_selfProfile)
         {
            if(ShortcutControl.getInstance().getShortcutView().isShowAMP() || ShortcutControl.getInstance().getShortcutView().isShowComboSkill() || ShortcutControl.getInstance().getShortcutView().isShowANP())
            {
               s_selfProfile.ShowMeHeadImg(false);
            }
            else
            {
               s_selfProfile.ShowMeHeadImg(true);
            }
            ShortcutControl.getInstance().getShortcutView().updateComboSkill();
         }
      }
      
      public static function updateRoleGMP(param1:RoleData) : void
      {
         if(s_pkView && s_pkView.visible)
         {
            s_pkView.updateRoleGMP(param1);
         }
         else if(s_selfProfile.visible)
         {
            if(param1.id != GameData.g_id)
            {
               return;
            }
            s_selfProfile.updateRoleGMP(param1);
         }
      }
   }
}

