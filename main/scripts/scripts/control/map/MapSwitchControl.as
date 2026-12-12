package control.map
{
   import Loading.LoadingConf;
   import cfg.Global;
   import cfg.staticCFG;
   import control.KeyControl;
   import control.effect.EffectControl;
   import control.gp.GPControl;
   import control.hide.HidePlayerControl;
   import control.hurt.HurtActControl;
   import control.pass.PassControl;
   import control.player.ActionControl;
   import control.player.MoveAllPlayerControl;
   import control.player.RoleBulletControl;
   import control.player.RoleControl;
   import control.player.RoleMonsterControl;
   import control.player.RolePlayerControl;
   import control.player.me.SkillMeActControl;
   import control.room.RoomControl;
   import control.sceneAnimation.SceneAnimationControl;
   import control.skill.SkillActControl;
   import control.system.SYNSystem;
   import control.ui.ChatControl;
   import control.ui.UIEnableControl;
   import control.vibrate.VibrateControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import data.passData.PassData;
   import data.passData.PassFollowData;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import data.soulAttrCalculater.SoulAttrCalculater;
   import debuge.DebugeLine;
   import event.EnterAreaEvent;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.events.Event;
   import flash.system.IME;
   import func.sportGameThird.SportGameThirdControl;
   import net.protocol.map.Send;
   import newFunc.thousandTower.ThousandTowerControl;
   import ui.buyMagpie.BuyMagpieControl;
   import ui.buyMagpie.BuyMagpieMode;
   import ui.loading.FightLoadingControl;
   import ui.map.BossPointArrow;
   import ui.map.MapSwitchInstance;
   import ui.pk.PKControl;
   import ui.profile.RoleInfoManager;
   import ui.reward.EvaluateAndRewardControl;
   import ui.sceneMovie.AdventureMovie;
   import ui.shortcut.ShortcutControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   
   public class MapSwitchControl
   {
      
      private static var g_instance:MapSwitchControl;
      
      private static var ELEMENT_SHOOT_NAME:Array = ["","火、九婴","冰、冰狐","火、麒麟","风、鹰","","雷、夔牛","雷、雷虎","雷、青龙","","","","","","","","地、神龟","水、神龟","火、神龟","风、神龟","暗、神龟","雷、神龟","冰、神龟"];
      
      public var isStartToSwitch:Boolean;
      
      public var m_isHideTransport:Boolean;
      
      public var m_commonAreaId:int;
      
      public function MapSwitchControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         init();
      }
      
      public static function getInstance() : MapSwitchControl
      {
         if(g_instance == null)
         {
            g_instance = new MapSwitchControl();
         }
         return g_instance;
      }
      
      private function init() : void
      {
         initListeners();
      }
      
      private function initListeners() : void
      {
         Global.g_NetEvents.addEventListener("GAME_REQ_AREA",requestSwitchCityToCity);
         Global.g_NetEvents.addEventListener("GAME_JOIN_INSTANCE",requestSwitchCityToInstance);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE",requestSwitchInstanceToInstance);
         Global.g_NetEvents.addEventListener("gameLeaveInstance",requestSwitchInstanceToCity);
         Global.g_NetEvents.addEventListener("PK_PLAYER_ESCAPE",requestSwitchPKToCity);
         Global.g_NetEvents.addEventListener("TD_JOIN_TD",requestSwitchCityToTD);
         Global.g_NetEvents.addEventListener("TD_LEAVE_TD",requestSwitchTDToCity);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_CITY_TO_CITY_SERVER",recieveSwitchCityToCity);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_CITY_TO_INSTANCE_SUCCESS",receiveSwitchCityToInstance);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE_TO_INSTANCE_SUCCESS",receiveSwitchInstanceToInstance);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",receiveSwitchInstanceToCity);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_CITY_TO_PK_SUCCESS",receiveSwitchCityToPK);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_PK_TO_CITY_SUCCESS",receiveSwitchPKToCity);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_CITY_TO_TD_SUCCESS",receiveSwitchCityToTD);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_TD_TO_CITY_SUCCESS",receiveSwitchTDToCity);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_CITY_TO_COMMON_SUCCESS",receiveSwitchCityToCommon);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_COMMON_TO_CITY_SUCCESS",receiveSwitchCommonToCity);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_COMMON_TO_INSTANCE_SUCCESS",receiveSwitchCommonToInstance);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_INSTANCE_TO_COMMON_SUCCESS",receiveSwitchInstanceToCommon);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_FAILED",receiveSwitchFailed);
         Global.g_NetEvents.addEventListener("GAME_SWITCH_MAP_SUCCESS_BEFORE_PLAYER_DATA",receiveSwitchMapSuccessBeforePlayerData);
         Global.g_NetEvents.addEventListener("gameInit",receiveSwitchMeInfoComplete);
         Global.g_NetEvents.addEventListener("GAME_SCENETYPE_SUCCESS_CHANGE",openBuyMagipe);
      }
      
      private function requestSwitchTDToCity(param1:GameEvent) : void
      {
         resetDatasWhenRequestSwitch();
      }
      
      private function requestSwitchCityToTD(param1:GameEvent) : void
      {
         resetDatasWhenRequestSwitch();
      }
      
      private function requestSwitchPKToCity(param1:GameEvent) : void
      {
         resetDatasWhenRequestSwitch();
      }
      
      private function requestSwitchCityToCity(param1:GameEvent) : void
      {
         resetDatasWhenRequestSwitch();
      }
      
      private function requestSwitchCityToInstance(param1:GameEvent) : void
      {
         resetDatasWhenRequestSwitch();
      }
      
      private function requestSwitchInstanceToInstance(param1:GameEvent) : void
      {
         resetDatasWhenRequestSwitch();
      }
      
      private function requestSwitchInstanceToCity(param1:GameEvent) : void
      {
         resetDatasWhenRequestSwitch();
         createPassSendData(1);
      }
      
      public function createPassSendData(param1:int = 0) : void
      {
         var _loc14_:AdventureData = null;
         var _loc5_:String = null;
         var _loc11_:PassData = null;
         var _loc6_:int = 0;
         var _loc3_:String = null;
         var _loc15_:String = null;
         var _loc16_:String = null;
         var _loc7_:String = null;
         var _loc4_:Array = null;
         var _loc10_:int = 0;
         var _loc12_:PropBaseData = null;
         var _loc8_:String = null;
         var _loc9_:Array = null;
         _loc10_ = 0;
         var _loc2_:Array = null;
         var _loc13_:PlayerData = GameData.me;
         if(_loc13_)
         {
            _loc14_ = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
            if(_loc14_ && _loc14_.ilimitBeast == 1)
            {
               _loc5_ = getBattleSoulDetail();
               _loc11_ = PassControl.getInstance().cachePassData;
               if(_loc11_ && _loc11_.startTime > 0)
               {
                  _loc6_ = int(DateManage.getInstance().getTime().time / 1000) - PassControl.getInstance().cachePassData.startTime;
                  _loc3_ = "未通关";
                  _loc15_ = "";
                  switch(param1 - 1)
                  {
                     case 0:
                        _loc15_ = "放弃战斗";
                        break;
                     case 1:
                        _loc15_ = "放弃复活";
                        break;
                     case 2:
                        _loc15_ = "时间已到";
                  }
                  if(PassControl.getInstance().isSuccess)
                  {
                     _loc15_ = "";
                     _loc3_ = "通关";
                     _loc6_ = int(PassControl.getInstance().cachePassData.endTime);
                  }
                  _loc16_ = int(_loc6_ / 60) + "分" + _loc6_ % 60 + "秒";
                  _loc7_ = "";
                  _loc10_ = 0;
                  while(_loc10_ < _loc11_.useItemList.length)
                  {
                     _loc4_ = _loc11_.useItemList[_loc10_];
                     _loc12_ = GameData.g_propList.getProp(_loc4_[0]);
                     if(_loc12_)
                     {
                        _loc7_ = _loc7_ + _loc12_.name + "x" + _loc4_[1] + ",";
                     }
                     _loc10_++;
                  }
                  _loc8_ = "";
                  _loc10_ = 0;
                  while(_loc10_ < _loc11_.activeElement.length)
                  {
                     _loc9_ = _loc11_.activeElement[_loc10_];
                     if(_loc9_[0] == 710001082)
                     {
                        _loc8_ = _loc8_ + "雷、青龙持续(" + _loc9_[0] + ")x" + _loc9_[1] + ",";
                     }
                     else
                     {
                        _loc8_ = _loc8_ + ELEMENT_SHOOT_NAME[_loc9_[0] % 100] + "(" + _loc9_[0] + ")x" + _loc9_[1] + ",";
                     }
                     _loc10_++;
                  }
                  _loc11_.startTime = 0;
                  _loc2_ = new Array({
                     "serverid":ServerList.lineId,
                     "fightType":RoomControl.getInstance().stateData.roomType,
                     "mapInfo":MapControl.getInstance().mapData.id + "|" + MapControl.getInstance().mapData.name,
                     "passInfo":_loc11_.id + "|" + _loc11_.name,
                     "result":_loc3_,
                     "reason":_loc15_,
                     "uroleid":_loc13_.id,
                     "soulDetail":_loc5_,
                     "account":GameData.me.account,
                     "server":CommonUtils.getServerDesc(),
                     "reliveCount":PassControl.getInstance().cachePassData.reliveCount,
                     "passTime":_loc16_,
                     "useTime:":_loc6_,
                     "useItem":_loc7_,
                     "activeElement":_loc8_,
                     "account":GameData.me.account.toString(),
                     "createTime":GameData.g_createTime.toString(),
                     "GpLvl":GPControl.getInstance().myGPData.vipLevel,
                     "GpDay":GPControl.getInstance().myGPData.vipDays
                  });
                  ReportLogUtils.send(_loc2_,"passResult");
               }
            }
         }
      }
      
      public function getBattleSoulDetail() : String
      {
         var _loc8_:SoulSlotData = null;
         var _loc7_:int = 0;
         var _loc1_:String = null;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc5_:PropBaseData = null;
         var _loc6_:String = null;
         var _loc10_:String = "{";
         var _loc4_:String = "";
         _loc7_ = 1;
         while(_loc7_ < 5)
         {
            _loc8_ = SoulModel.getInstance().getSoul(_loc7_);
            _loc4_ = "";
            if(_loc8_)
            {
               _loc1_ = _loc8_.ball.name;
               if(_loc8_.slotId == GameData.me.slotID)
               {
                  SoulAttrCalculater.getInstance().calcAttr(_loc8_.ball);
                  _loc9_ = int(SoulAttrCalculater.getInstance().combat);
                  _loc2_ = int(SoulAttrCalculater.getInstance().combatOrbment);
                  _loc1_ = "出战·(" + _loc1_ + ",等级:" + _loc8_.ball.soulBallLv + ",品质:" + _loc8_.ball.quality + ",总战力:" + _loc9_ + ",星魂战力:" + _loc2_ + ")";
                  if(_loc8_.ball.beastId > 0)
                  {
                     _loc3_ = "";
                     _loc5_ = GameData.g_propList.getProp(_loc8_.ball.beastId);
                     if(_loc5_)
                     {
                        _loc3_ = ":" + _loc5_.name;
                     }
                     _loc6_ = _loc3_ + "(等级:" + _loc8_.ball.beastLvl + ",资质:" + _loc8_.ball.beastAbility + ")";
                     _loc4_ = _loc1_ + _loc6_ + ",";
                  }
                  else
                  {
                     _loc4_ = _loc1_;
                  }
               }
            }
            _loc10_ += _loc4_;
            _loc7_++;
         }
         return _loc10_ + "}";
      }
      
      private function resetDatasWhenRequestSwitch() : void
      {
         isStartToSwitch = true;
         RolePlayerControl.getInstance().limitMeWhenSwitchMap(isStartToSwitch);
      }
      
      private function receiveSwitchFailed(param1:GameEvent) : void
      {
         isStartToSwitch = false;
         RolePlayerControl.getInstance().limitMeWhenSwitchMap(this.isStartToSwitch);
      }
      
      private function receiveSwitchCommonToCity(param1:GameEvent) : void
      {
         staticCFG.GameArea = 1;
         resetSceneVisible();
      }
      
      private function receiveSwitchCityToCommon(param1:GameEvent) : void
      {
         staticCFG.GameArea = 8;
         resetSceneVisible();
      }
      
      private function receiveSwitchCommonToInstance(param1:GameEvent) : void
      {
         staticCFG.GameArea = 2;
         ChatControl.getInstance().outputPanel.onSwitchToInstance();
         resetSceneVisible();
         Global.g_sceneMonsterCount = 0;
         IME.enabled = false;
      }
      
      private function receiveSwitchInstanceToCommon(param1:GameEvent) : void
      {
         staticCFG.GameArea = 8;
         ChatControl.getInstance().outputPanel.onSwitchToCity();
         if(SportGameThirdControl.getInstance().checkIsTreasurePass())
         {
            SportGameThirdControl.getInstance().calReward();
         }
         else
         {
            AdventureMovie.resetTypeAndPlay();
         }
         resetSceneVisible();
      }
      
      private function recieveSwitchCityToCity(param1:GameEvent) : void
      {
         staticCFG.GameArea = 1;
         resetSceneVisible();
      }
      
      private function receiveSwitchCityToInstance(param1:GameEvent) : void
      {
         ChatControl.getInstance().outputPanel.onSwitchToInstance();
         staticCFG.GameArea = 2;
         resetSceneVisible();
         Global.g_sceneMonsterCount = 0;
         IME.enabled = false;
      }
      
      private function receiveSwitchInstanceToInstance(param1:GameEvent) : void
      {
         var _loc2_:PassFollowData = null;
         if(Global.g_sceneMonsterCount > 0)
         {
            Global.g_LocalEvents.dispatchEvent(new EnterAreaEvent("enter_area",MapControl.getInstance().mapData.id));
         }
         if(staticCFG.currentFightArea == 0)
         {
            ChatControl.getInstance().outputPanel.onSwitchToInstance();
         }
         staticCFG.GameArea = 2;
         resetSceneVisible();
         var _loc3_:int = int(param1.Parameter);
         if(staticCFG.currentFightArea == 5 || staticCFG.currentFightArea == 7 || staticCFG.currentFightArea == 8)
         {
            MapSwitchInstance.getInstance().setSwitchState(_loc3_);
         }
         Global.g_sceneMonsterCount = 0;
         IME.enabled = false;
         if(ThousandTowerControl.getInstance().checkThousandTowerIsPop())
         {
            _loc2_ = PassControl.getInstance().follow;
            if(_loc2_)
            {
               _loc2_.resetEnterTime();
            }
         }
      }
      
      private function receiveSwitchInstanceToCity(param1:GameEvent) : void
      {
         if(staticCFG.GameArea == 2)
         {
            staticCFG.GameArea = 1;
            ChatControl.getInstance().outputPanel.onSwitchToCity();
         }
         if(SportGameThirdControl.getInstance().checkIsTreasurePass())
         {
            SportGameThirdControl.getInstance().calReward();
         }
         else if(MapControl.getInstance().mapData.name != "绝境求生")
         {
            if(MapControl.getInstance().mapData.name != "混世魔王")
            {
               AdventureMovie.resetTypeAndPlay();
            }
         }
         staticCFG.GameArea = 1;
         resetSceneVisible();
      }
      
      public function reconnectToCity() : void
      {
         staticCFG.GameArea = 1;
         resetSceneVisible();
         ChatControl.getInstance().outputPanel.onSwitchToCity();
      }
      
      private function receiveSwitchCityToPK(param1:GameEvent) : void
      {
         staticCFG.GameArea = 3;
         ChatControl.getInstance().outputPanel.onSwitchToInstance();
         resetSceneVisible();
         IME.enabled = false;
      }
      
      private function receiveSwitchPKToCity(param1:GameEvent) : void
      {
         staticCFG.GameArea = 1;
         ChatControl.getInstance().outputPanel.onSwitchToCity();
         resetSceneVisible();
         PKControl.getInstance().clear();
      }
      
      private function receiveSwitchCityToTD(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea == 0)
         {
            ChatControl.getInstance().outputPanel.onSwitchToInstance();
         }
         staticCFG.GameArea = 2;
         resetSceneVisible();
         IME.enabled = false;
      }
      
      private function receiveSwitchTDToCity(param1:GameEvent) : void
      {
         if(staticCFG.currentFightArea == 2)
         {
            ChatControl.getInstance().outputPanel.onSwitchToCity();
         }
         staticCFG.GameArea = 1;
         resetSceneVisible();
      }
      
      private function receiveSwitchMeInfoComplete(param1:GameEvent) : void
      {
         staticCFG.g_mapID = param1.Parameter;
         resetMeStateWhenSwitchMap();
         resetDatasWhenGetMeInfoFormServer();
         resetSceneVisible();
         RolePlayerControl.getInstance().addPlayer(GameData.me);
      }
      
      public function resetSceneVisible() : void
      {
         UIEnableControl.resetAllByMap();
      }
      
      private function clearLastMapDatasWhenSwitchMap() : void
      {
         Global.g_hasMoveMeByTween = true;
         VibrateControl.getInstance().clear();
         RoleMonsterControl.getInstance().clear();
         MapDecorationControl.getInstance().clear();
         MapParticleControl.getInstance().destroy();
         SkillActControl.getInstance().clear();
         HurtActControl.getInstance().clear();
         SkillMeActControl.getInstance().clear();
         ActionControl.getInstance().clear();
         EffectControl.getInstance().clear();
         DebugeLine.clearLine();
         EvaluateAndRewardControl.getInstance().clear();
         BossPointArrow.getBossPointArrow().destroy();
         MapDialogControl.getInstance().closeMapdialog();
         MoveAllPlayerControl.getInstance().clear();
         RoleControl.getInstance().clear();
         m_isHideTransport = true;
         if(staticCFG.currentFightArea == 0)
         {
            KeyControl.last_active_skill_key = 0;
            GameData.g_CopyCd1 = [0,0,0];
            LoadingConf.g_resManager.onSwitchMap();
         }
         SkillActControl.getInstance().lastReleaseSkillX = 0;
         SkillActControl.getInstance().lastReleaseSkillY = 0;
         RoleBulletControl.getInstance().cachePositionX = 0;
         RoleBulletControl.getInstance().cachePositionY = 0;
      }
      
      private function resetDatasWhenGetMeInfoFormServer() : void
      {
         clearLastMapDatasWhenSwitchMap();
         MapControl.getInstance().switchMap(staticCFG.g_mapID);
         Global.g_LocalEvents.dispatchEvent(new GameEvent("STORY_SWITCH_MAP"));
         RoleControl.getInstance().resetAfterMapSwitch();
         MapSwitchInstance.getInstance().switchInstance();
         RoleInfoManager.onSwitchMap();
         MoveAllPlayerControl.getInstance().onSwitchMap();
         ShortcutControl.getInstance().setVersusBottonVisible();
         HidePlayerControl.getInstance().closeHideWindowBySwitchMap();
         synMeXYToServer();
         isStartToSwitch = false;
         RolePlayerControl.getInstance().limitMeWhenSwitchMap(isStartToSwitch);
         ActionControl.getInstance().renewPlayerDirPanelDirActId(GameData.me,-1,true);
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("scene_change"));
         ShortcutControl.getInstance().setShowPlayerBtnEnabled();
         PassControl.getInstance().onSwitchMap();
         SceneAnimationControl.getInstance().resetState();
      }
      
      public function receiveSwitchMapSuccessBeforePlayerData(param1:Event) : void
      {
         RoleControl.getInstance().clear();
         RoleControl.getInstance().resetMeBuff();
      }
      
      public function doSomethingAfterRecieveMonsterList(param1:int) : void
      {
         BossPointArrow.getBossPointArrow().checkArrow();
         MapControl.getInstance().resetSwitchEnable(m_isHideTransport);
         Global.g_LocalEvents.dispatchEvent(new GameEvent("STORY_MONSTER_LIST"));
         if(m_isHideTransport)
         {
            m_isHideTransport = false;
         }
      }
      
      public function resetMeStateWhenSwitchMap() : void
      {
         if(GameData.me)
         {
            if(GameData.me.actID != 1 && GameData.me.actID != 33 && GameData.me.actID != 38 || GameData.me.actID != 4)
            {
               if(GameData.me.actID == 102 || GameData.me.actID == 101)
               {
                  GameData.me.actID = 101;
               }
               else
               {
                  GameData.me.actID = 4;
               }
            }
         }
      }
      
      public function synMeXYToServer() : void
      {
         if(!(staticCFG.GameArea == 2 || staticCFG.GameArea == 3))
         {
            SYNSystem.setMoveSYN(false);
         }
      }
      
      private function openBuyMagipe(param1:GameEvent) : void
      {
         if(BuyMagpieMode.getInstance().isCanBuyMagpie && staticCFG.currentFightArea == 0)
         {
            BuyMagpieMode.getInstance().isCanBuyMagpie = false;
            BuyMagpieControl.getInstance().openPanel();
         }
      }
      
      public function enterCommonArea(param1:int) : void
      {
         m_commonAreaId = param1;
         FightLoadingControl.getInstance().type = 1;
         FightLoadingControl.getInstance().start(onLoadingFightResCompleted);
      }
      
      public function exitCommonArea() : void
      {
         AdventureMovie.resetTypeAndPlay();
         Send.worldMapSwitchCity(10101);
      }
      
      private function onLoadingFightResCompleted() : void
      {
         Send.worldMapSwitchCity(m_commonAreaId);
      }
   }
}

