package control.player
{
   import cfg.Global;
   import cfg.constBuffByHandCFG;
   import cfg.staticCFG;
   import control.ObjectManager;
   import control.RenderControl;
   import control.TopPetControl;
   import control.TweenControl;
   import control.buff.BuffControl;
   import control.buff.client.BuffLimiteSwitchAllMap;
   import control.buff.server.BuffElement;
   import control.hurt.HurtActControl;
   import control.map.MapControl;
   import control.player.me.SkillReleaseUtil;
   import control.ridePet.RidePetControl;
   import control.room.RoomControl;
   import control.skill.HitTestCampManage;
   import control.skill.SkillActControl;
   import data.GameData;
   import data.IroleData;
   import data.MoveData;
   import data.PlayerData;
   import event.LocalEvent;
   import flash.display.DisplayObjectContainer;
   import flash.utils.Dictionary;
   import func.PKRace.PKRaceControl;
   import render.IRenderItem;
   import render.role.Player;
   import render.role.Player4Story;
   import ui.shortcut.ShortcutControl;
   import utils.FCopyObj;
   
   public final class RolePlayerControl
   {
      
      public static const MAX_IN_VIEW:int = 70;
      
      private static var g_instance:RolePlayerControl;
      
      private var m_playerDisplayList:Dictionary;
      
      private var m_buffLimitSwitchAllMap:BuffLimiteSwitchAllMap;
      
      private var preserveDisplayList:Array = [];
      
      private var preservePlayerDatas:Array = [];
      
      private var m_hideScene:Boolean = true;
      
      private var m_otherPlayerVisible:Boolean = true;
      
      public function RolePlayerControl()
      {
         super();
         if(g_instance)
         {
            throw Error("单例");
         }
         this.init();
      }
      
      public static function getInstance() : RolePlayerControl
      {
         if(g_instance == null)
         {
            g_instance = new RolePlayerControl();
         }
         return g_instance;
      }
      
      public function get hideScene() : Boolean
      {
         return m_hideScene;
      }
      
      public function set hideScene(param1:Boolean) : void
      {
         m_hideScene = param1;
      }
      
      private function init() : void
      {
         this.m_playerDisplayList = new Dictionary();
         this.m_buffLimitSwitchAllMap = new BuffLimiteSwitchAllMap();
         Global.g_LocalEvents.addEventListener("PLAYER_RELIVE",onPlayerRelive);
         Global.g_LocalEvents.addEventListener("PLAYER_DEAD",onPlayerDead);
      }
      
      private function onPlayerRelive(param1:LocalEvent) : void
      {
         if(!param1)
         {
            return;
         }
         playerSlillLevelUp(param1.Parameter);
         var _loc2_:PlayerData = GameData.g_playerList.getPlayer(param1.Parameter);
         if(_loc2_)
         {
            HurtActControl.getInstance().killHurtActByRoleID(param1.Parameter);
            if(_loc2_.h != 0)
            {
               ActionControl.getInstance().startJumpDown(_loc2_);
            }
            else
            {
               _loc2_.actID = 1;
            }
         }
      }
      
      private function onPlayerDead(param1:LocalEvent) : void
      {
         if(param1 && param1.Parameter && param1.Parameter is IroleData)
         {
            BuffControl.getInstance().removeRoleBuffContainer(param1.Parameter as IroleData);
         }
      }
      
      public function limitMeWhenSwitchMap(param1:Boolean) : void
      {
         if(param1)
         {
            BuffControl.getInstance().addClientBuff(m_buffLimitSwitchAllMap,GameData.g_id);
         }
         else
         {
            BuffControl.getInstance().removeBuff(GameData.g_id,constBuffByHandCFG.BUFF_LIMIT_SWITCH_ALL_MAP);
         }
      }
      
      public function movePlayerFromeServer(param1:MoveData, param2:Boolean = false) : void
      {
         var _loc3_:Player = null;
         if(GameData.me == null)
         {
            return;
         }
         if(param2 == false && param1.id == GameData.g_id)
         {
            return;
         }
         var _loc4_:PlayerData = GameData.g_playerList.getPlayer(param1.id);
         if(_loc4_ == null)
         {
            return;
         }
         if(_loc4_.noForceSysMove)
         {
            return;
         }
         _loc4_.x = param1.x;
         _loc4_.y = param1.y;
         _loc4_.speed = param1.speed;
         _loc4_.dir = param1.dir;
         _loc4_.panelDir = param1.panelDir;
         if(HurtActControl.getInstance().isHurting(_loc4_))
         {
            return;
         }
         if(param1.h == 0)
         {
            if(_loc4_.h != 0)
            {
               ActionControl.getInstance().forceRemoveJumpUpAndDown(_loc4_);
            }
            _loc4_.h = 0;
            _loc4_.jumpSpeedX = 0;
         }
         if(_loc4_.curSkillID != 0)
         {
            SkillActControl.getInstance().killSkillWhenJumpDownComplete(_loc4_);
         }
         if(param1.h == 1)
         {
            param1.h = 0;
            ActionControl.getInstance().startJumpUp(_loc4_);
         }
         if(_loc4_.actID != param1.actID && param1.actID == 60)
         {
            if(SkillReleaseUtil.checkSoulInArray(_loc4_.soulID))
            {
               _loc3_ = RolePlayerControl.getInstance().getPlayer(_loc4_.id) as Player;
               if(_loc3_)
               {
                  _loc3_.sayNewYearTalk();
               }
            }
         }
         _loc4_.actID = param1.actID;
         if(_loc4_.buffContainer && _loc4_.buffContainer.blockKeyMove(-1) && _loc4_.buffContainer.blockJump() && _loc4_.pauseTime > 0)
         {
            if(param1.h > 0 && param1.h != 1)
            {
               _loc4_.h = -param1.h;
            }
         }
         if(param1.h > 1)
         {
            ActionControl.getInstance().addJumpUporJumpDownByActId(_loc4_);
         }
         if(_loc4_.id != GameData.me.id)
         {
            if(_loc4_.soulID == 10060 && param1.actID == 19)
            {
               ActionControl.getInstance().stopJumpUpOrDnow(_loc4_.id);
            }
         }
      }
      
      public function getPlayerFromAll(param1:int) : IroleData
      {
         var _loc3_:PlayerData = GameData.g_playerList.getPlayer(param1) as PlayerData;
         var _loc2_:PlayerData = GameData.g_audienceList.getPlayer(param1) as PlayerData;
         if(_loc3_)
         {
            return _loc3_;
         }
         if(_loc2_)
         {
            return _loc2_;
         }
         return null;
      }
      
      public function getPlayer(param1:int) : IRenderItem
      {
         return this.m_playerDisplayList[param1];
      }
      
      public function removePlayer(param1:int, param2:Boolean = true) : Boolean
      {
         ShortcutControl.getInstance().updateAudienceList();
         var _loc4_:IroleData = GameData.g_playerList.removePlayer(param1);
         var _loc3_:IRenderItem = this.m_playerDisplayList[param1];
         if(_loc4_ == null)
         {
            return false;
         }
         if(_loc3_ == null)
         {
            return false;
         }
         HitTestCampManage.removeRole(_loc4_);
         if(_loc3_.self.parent)
         {
            _loc3_.self.parent.removeChild(_loc3_.self);
         }
         _loc4_.isRemoveFromStage = param2;
         staticCFG.popSpriteList(_loc3_.self);
         delete this.m_playerDisplayList[param1];
         if(_loc4_.id != GameData.g_id)
         {
            BuffControl.getInstance().removeRoleBuffContainer(_loc4_);
         }
         _loc4_.HP = -1;
         var _loc5_:Player = _loc3_ as Player;
         RidePetControl.getInstance().removeRidePetFromRole(_loc5_.data);
         TopPetControl.getInstance().removeTopPetFromRole(_loc5_.data);
         _loc5_.clear();
         ObjectManager.getInstance().recyclePlayer(_loc5_);
         RoleBulletControl.getInstance().removeBulletByPlayer(param1);
         return true;
      }
      
      public function addPlayer_fake(param1:PlayerData, param2:DisplayObjectContainer = null) : void
      {
         param1.classID = param1.soulID;
         param1.siteType = 0;
         if(param1.panelDir == 0)
         {
            param1.panelDir = 1;
         }
         if(param1.id == GameData.g_id)
         {
            GameData.me = param1;
         }
         else if(param1.HP > 0)
         {
            if(param1.actID == 101 || param1.actID == 102)
            {
               param1.actID = 101;
            }
         }
         if(param1.actID == 102 || param1.actID == 101)
         {
            param1.h *= -1;
         }
         else
         {
            param1.h = 0;
         }
         if(param1.actID == 1 || param1.actID == 33 || param1.actID == 38 || param1.actID == 50)
         {
            if(staticCFG.GameArea == 1)
            {
               param1.actID = 4;
            }
         }
         var _loc4_:Player4Story = ObjectManager.getInstance().getPlayer4Story();
         _loc4_.reset(param1);
         if(staticCFG.isPK3Compete && param1.id != GameData.g_id)
         {
            _loc4_.showHPBar = true;
         }
         else
         {
            _loc4_.showHPBar = false;
         }
         if(MapControl.getInstance().mapData)
         {
            _loc4_.resetShadow(MapControl.getInstance().mapData.shadowType);
         }
         RenderControl.getInstance().addItem(_loc4_);
         GameData.g_playerList.addPlayer(param1.id,param1);
         HitTestCampManage.addRole(param1);
         m_playerDisplayList[param1.id] = _loc4_;
         param2.addChild(_loc4_);
         _loc4_.visible = m_otherPlayerVisible;
         var _loc3_:BuffElement = new BuffElement(param1);
         BuffControl.getInstance().addClientBuff(_loc3_,param1.id);
         RidePetControl.getInstance().checkAndAddRidePet(param1);
         TopPetControl.getInstance().checkAndAddTopPet(param1);
      }
      
      public function addPlayer(param1:PlayerData) : void
      {
         var _loc4_:Player = null;
         var _loc3_:BuffElement = null;
         if(m_hideScene)
         {
            return;
         }
         var _loc2_:int = RoomControl.getInstance().getTempSiteType(param1.id);
         param1.siteType = _loc2_;
         if(this.isPlayerDataPerserver(param1.id))
         {
            if(this.m_playerDisplayList[param1.id] && param1.siteType == 0)
            {
               return;
            }
         }
         this.removePlayer(param1.id);
         if(staticCFG.isPkMode)
         {
            param1.panelDir = param1.social <= 1 ? 1 : -1;
         }
         else if(param1.panelDir == 0)
         {
            param1.panelDir = 1;
         }
         if(param1.id == GameData.g_id)
         {
            GameData.me = param1;
         }
         else if(param1.HP > 0)
         {
            if(param1.actID == 101 || param1.actID == 102)
            {
               param1.actID = 101;
            }
         }
         if(param1.actID == 102 || param1.actID == 101)
         {
            param1.h *= -1;
         }
         else
         {
            param1.h = 0;
         }
         if(param1.actID == 1 || param1.actID == 33 || param1.actID == 38 || param1.actID == 50)
         {
            if(staticCFG.GameArea == 1)
            {
               param1.actID = 4;
            }
         }
         if(param1.siteType != 1)
         {
            _loc4_ = ObjectManager.getInstance().getPlayer();
            _loc4_.reset(param1);
            if(staticCFG.isPK3Compete && param1.id != GameData.g_id)
            {
               _loc4_.showHPBar = true;
            }
            else
            {
               _loc4_.showHPBar = false;
            }
            if(MapControl.getInstance().mapData)
            {
               _loc4_.resetShadow(MapControl.getInstance().mapData.shadowType);
            }
            if(param1.id == GameData.g_id)
            {
               TweenControl.getInstance().addTweenBefore(_loc4_);
            }
            else
            {
               RenderControl.getInstance().addItem(_loc4_);
            }
            GameData.g_playerList.addPlayer(param1.id,param1);
            HitTestCampManage.addRole(param1);
            m_playerDisplayList[param1.id] = _loc4_;
            Global.g_SceneManager.addChildToScene(_loc4_,3);
            staticCFG.pushSpriteList(_loc4_.self);
            _loc4_.visible = m_otherPlayerVisible;
            _loc3_ = new BuffElement(param1);
            BuffControl.getInstance().addClientBuff(_loc3_,param1.id);
            if(PKRaceControl.getInstance().checkBornJump())
            {
               param1.h = -150;
               param1.actID = 6;
               ActionControl.getInstance().startJumpDown(param1,320,true);
            }
         }
         RidePetControl.getInstance().checkAndAddRidePet(param1);
         TopPetControl.getInstance().checkAndAddTopPet(param1);
      }
      
      public function setOtherPlayerVisible(param1:Boolean) : void
      {
         if(m_otherPlayerVisible == param1)
         {
            return;
         }
         m_otherPlayerVisible = param1;
         for each(var _loc2_:Player in m_playerDisplayList)
         {
            if(_loc2_.data.id != GameData.g_id)
            {
               _loc2_.visible = param1;
            }
         }
      }
      
      public function playerLevelUpdate(param1:int) : void
      {
         var _loc2_:Player = m_playerDisplayList[param1];
         _loc2_.addEffect(7,-5,1,"ACT_movie");
      }
      
      public function playerGetTask(param1:int) : void
      {
      }
      
      public function playerOverTask(param1:int) : void
      {
      }
      
      public function playerSlillLevelUp(param1:int) : void
      {
         var _loc2_:Player = this.m_playerDisplayList[param1];
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.addEffect(14,-8,1,"ACT_movie");
      }
      
      public function playerSwitchSoul(param1:int) : void
      {
         var _loc2_:Player = this.m_playerDisplayList[param1];
         if(_loc2_)
         {
            _loc2_.addEffect(14,-10,1,"ACT_movie");
         }
      }
      
      public function playerSoulLvUp(param1:int) : void
      {
         var _loc2_:Player = this.m_playerDisplayList[param1];
         if(_loc2_)
         {
            _loc2_.addEffect(7,-11,1,"ACT_movie");
         }
      }
      
      public function resetAllRoleShadow(param1:int) : void
      {
         var _loc2_:Player = null;
         for each(_loc2_ in this.m_playerDisplayList)
         {
            _loc2_.resetShadow(param1);
         }
      }
      
      public function clearAllRole() : void
      {
         var _loc1_:String = null;
         var _loc2_:* = null;
         var _loc4_:int = 0;
         var _loc5_:PlayerData = GameData.me;
         this.preserveDisplayList.length = 0;
         this.preservePlayerDatas.length = 0;
         var _loc3_:Dictionary = FCopyObj.cloneDic(GameData.g_playerList.map.content);
         for(_loc1_ in _loc3_)
         {
            _loc4_ = int(_loc1_);
            this.removePlayer(_loc4_);
         }
         this.m_playerDisplayList = new Dictionary();
         GameData.g_playerList.map.clear();
         GameData.me = _loc5_;
      }
      
      public function clear() : void
      {
         var _loc4_:String = null;
         var _loc1_:* = null;
         var _loc2_:int = 0;
         this.preserveDisplayList.length = 0;
         this.preservePlayerDatas.length = 0;
         var _loc3_:Dictionary = FCopyObj.cloneDic(GameData.g_playerList.map.content);
         for(_loc4_ in _loc3_)
         {
            _loc2_ = int(_loc4_);
            if(!this.isPlayerDataPerserver(_loc2_))
            {
               this.removePlayer(_loc2_);
            }
            else
            {
               this.filterPreserver(_loc2_);
            }
         }
         this.m_playerDisplayList = new Dictionary();
         GameData.g_playerList.map.clear();
         this.putPreserverBack();
      }
      
      private function putPreserverBack() : void
      {
         var _loc2_:Player = null;
         var _loc1_:PlayerData = null;
         for each(_loc2_ in this.preserveDisplayList)
         {
            this.m_playerDisplayList[_loc2_.data.id] = _loc2_;
         }
         for each(_loc1_ in this.preservePlayerDatas)
         {
            GameData.g_playerList.addPlayer(_loc1_.id,_loc1_);
            HitTestCampManage.addRole(_loc1_);
         }
      }
      
      private function filterPreserver(param1:int) : void
      {
         var _loc2_:IRenderItem = this.m_playerDisplayList[param1];
         if(_loc2_)
         {
            this.preserveDisplayList.push(_loc2_);
         }
         var _loc3_:PlayerData = GameData.g_playerList.getPlayer(param1);
         if(_loc3_)
         {
            _loc3_.isRemoveFromStage = false;
            this.preservePlayerDatas.push(_loc3_);
         }
      }
      
      public function getPreservePlayerData(param1:int) : PlayerData
      {
         return GameData.g_playerList.getPlayer(param1);
      }
      
      public function isPlayerDataPerserver(param1:int) : Boolean
      {
         if(param1 == GameData.g_id)
         {
            return true;
         }
         if(staticCFG.GameArea == 1)
         {
            return false;
         }
         return false;
      }
   }
}

