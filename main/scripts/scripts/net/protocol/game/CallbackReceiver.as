package net.protocol.game
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.AchieveRewardControl;
   import control.MoneyControl;
   import control.escapemonster.EscapeMonsterController;
   import control.gp.GPControl;
   import control.map.MapControl;
   import control.map.MapGridControl;
   import control.map.MapSwitchControl;
   import control.obstacleMonster.ObstacleMonsterController;
   import control.pass.PassControl;
   import control.pass.normalPass.NormalPassData;
   import control.player.AttackControl;
   import control.player.RoleDropItemControl;
   import control.player.RoleMonsterControl;
   import control.player.RolePlayerControl;
   import control.player.RoleSceneItemControl;
   import control.player.me.SkillMeActControl;
   import control.practiceTower.PracticeTowerControl;
   import control.room.RoomControl;
   import control.room.RoomPlayerItemData;
   import control.skill.HitTestCampManage;
   import control.skill.SkillActControl;
   import control.ui.ChatControl;
   import data.DataChatMsg;
   import data.GameData;
   import data.IroleData;
   import data.LogOnData;
   import data.MonsterData;
   import data.MoveData;
   import data.PlayerData;
   import data.SceneDropItemData;
   import data.SceneItemData;
   import data.SceneItemStateData;
   import data.ServerList;
   import data.map.MonsterInfo;
   import data.propData.PropBaseData;
   import data.skill.SkillData;
   import debug.DebugTime;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.events.Event;
   import flash.utils.ByteArray;
   import func.GPTimeOver.GPTimeOverControl;
   import func.nation.UnitedNationsModule;
   import net.Gateway;
   import newFunc.teamHall.TeamHallControl;
   import render.IRenderItem;
   import render.role.Monster;
   import render.role.Player;
   import ui.backpack.BackpackControl;
   import ui.log.LogManager;
   import ui.map.BossPointArrow;
   import ui.pk.PKControl;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import ui.shortcut.ShortcutControl;
   import ui.story.NewStoryModule;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.game.CallbackReceiver";
      
      private static var currentRoleSimpleData:ByteArray;
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1281,receiveSetVal);
         Gateway.register(1292,updateAttributes);
         Gateway.register(1329,receiveSetMap);
         Gateway.register(1312,receiveNewAttr);
         Gateway.register(284,onExpInfo);
         Gateway.register(2315,onSetSouna);
         Gateway.register(780,playerMove);
         Gateway.register(1285,selfLevelUp);
         Gateway.register(1286,otherLevelUp);
         Gateway.register(773,oplayerEnterAOI);
         Gateway.register(819,oplayerEnterAOIEx);
         Gateway.register(783,playerLeaveAOI);
         Gateway.register(782,objLeaveAOI);
         Gateway.register(795,forceSyncPos);
         Gateway.register(791,monsterList);
         Gateway.register(775,monsterEnter);
         Gateway.register(781,monsterMove);
         Gateway.register(784,monsterLeaveAOI);
         Gateway.register(5576,receivePassSweep);
         Gateway.register(804,RoleAttribute);
         Gateway.register(805,readRoleList);
         Gateway.register(517,receiveGuideStep);
         Gateway.register(530,onSyncCount);
         Gateway.register(799,sceneItemList);
         Gateway.register(836,sceneItemAdd);
         Gateway.register(837,sceneSoulSkinChange);
         Gateway.register(800,sceneItemState);
         Gateway.register(801,sceneAddDropItem);
         Gateway.register(802,sceneDropItemPicked);
         Gateway.register(803,sceneDropItemPickCount);
         Gateway.register(1323,onServerCallUseSkill);
         Gateway.register(831,monsterEscapeAOI);
         Gateway.register(1328,monsterAppearAOI);
         Gateway.register(838,objShiftMove);
      }
      
      public static function updateAttributes(param1:ByteArray) : void
      {
         var _loc6_:RoomPlayerItemData = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc7_:int = param1.readInt();
         var _loc11_:int = int(param1.readUnsignedInt());
         var _loc8_:int = int(param1.readUnsignedInt());
         if(_loc8_ == 0)
         {
            trace("[ATTRIBUTE] 属性列表为空。");
            return;
         }
         if(_loc11_ == 0)
         {
            trace("[ATTRIBUTE] 除人外还未做好处理。");
            return;
         }
         var _loc4_:PlayerData = null;
         var _loc12_:Boolean = false;
         var _loc5_:PlayerData = null;
         if(_loc11_ == GameData.g_id)
         {
            _loc12_ = true;
            _loc4_ = GameData.me;
            _loc6_ = RoomControl.getInstance().stateData.getRoomPlayerById(_loc11_);
            if(_loc6_)
            {
               _loc5_ = _loc6_.playerData;
            }
         }
         else
         {
            _loc4_ = GameData.g_playerList.getPlayer(_loc11_);
            _loc6_ = RoomControl.getInstance().stateData.getRoomPlayerById(_loc11_);
            if(_loc6_)
            {
               _loc5_ = _loc6_.playerData;
            }
            if(_loc4_ == null && _loc5_ == null)
            {
               trace("[ATTRIBUTE] 更新属性失败。未能找到对象。");
               return;
            }
         }
         _loc9_ = 0;
         while(_loc9_ < _loc8_)
         {
            _loc10_ = param1.readShort();
            _loc2_ = param1.readInt();
            if(_loc4_)
            {
               _loc4_.updateAttr(_loc10_,_loc2_);
               if(_loc4_.id == GameData.me.id && _loc10_ == 20)
               {
                  _loc3_ = new Array({
                     "lineId":ServerList.lineId,
                     "pid":GameData.me.id.toString(),
                     "name":GameData.me.name,
                     "time":CommonUtils.getTimeDesc(),
                     "server":CommonUtils.getServerDesc(),
                     "tael":MoneyControl.getInstance().tael,
                     "add":0
                  });
                  ReportLogUtils.send(_loc3_,"taelChangeLog");
               }
            }
            if(_loc5_)
            {
               _loc5_.updateAttr(_loc10_,_loc2_);
            }
            _loc9_++;
         }
         if(_loc12_)
         {
            RoleInfoManager.updateMineAttr();
         }
         RoleInfoManager.updateRole(_loc4_);
         if(_loc5_)
         {
            trace("更新了房间中玩家的信息，所以房间刷新");
            RoomControl.getInstance().refresh();
         }
      }
      
      public static function receiveNewAttr(param1:ByteArray) : void
      {
         var _loc4_:int = int(param1.readUnsignedByte());
         var _loc2_:int = param1.readInt();
         var _loc3_:PlayerData = GameData.me;
         _loc3_.updateAttr(_loc4_,_loc2_);
      }
      
      public static function receiveSetMap(param1:ByteArray) : void
      {
         var _loc2_:PlayerData = null;
         var _loc3_:int = int(param1.readUnsignedInt());
         if(_loc3_ == GameData.g_id)
         {
            _loc2_ = GameData.me;
         }
         else
         {
            _loc2_ = GameData.g_playerList.getPlayer(_loc3_);
         }
         ByteArrayUtils.readMapData(_loc2_,param1);
      }
      
      public static function receiveSetVal(param1:ByteArray) : void
      {
         var _loc9_:RoomPlayerItemData = null;
         var _loc10_:PlayerData = null;
         var _loc3_:int = 0;
         var _loc12_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:Array = null;
         var _loc13_:IRenderItem = null;
         var _loc7_:Player = null;
         _loc7_ = null;
         _loc7_ = null;
         var _loc11_:int = int(param1.readUnsignedInt());
         var _loc6_:int = int(param1.readUnsignedInt());
         var _loc14_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         if(_loc6_ == 0)
         {
            return;
         }
         var _loc8_:PlayerData = null;
         var _loc15_:Boolean = false;
         if(_loc6_ == GameData.g_id)
         {
            _loc8_ = GameData.me;
            _loc15_ = true;
            _loc9_ = RoomControl.getInstance().stateData.getRoomPlayerById(_loc6_);
            if(_loc9_)
            {
               _loc10_ = _loc9_.playerData;
            }
         }
         else
         {
            _loc8_ = GameData.g_playerList.getPlayer(_loc6_);
            _loc9_ = RoomControl.getInstance().stateData.getRoomPlayerById(_loc6_);
            if(_loc9_)
            {
               _loc10_ = _loc9_.playerData;
            }
            if(_loc8_ == null && _loc10_ == null)
            {
               return;
            }
         }
         if(_loc8_)
         {
            _loc3_ = int(_loc8_.curCMP);
            if(_loc8_.id == GameData.me.id)
            {
               _loc12_ = int(MoneyControl.getInstance().tael);
            }
            _loc8_.updateAttr(_loc14_,_loc2_);
            if(_loc8_.id == GameData.me.id && _loc14_ == 20)
            {
               _loc5_ = int(MoneyControl.getInstance().tael);
               if(_loc5_ != _loc12_)
               {
                  _loc4_ = new Array({
                     "lineId":ServerList.lineId,
                     "pid":GameData.me.id.toString(),
                     "name":GameData.me.name,
                     "time":CommonUtils.getTimeDesc(),
                     "server":CommonUtils.getServerDesc(),
                     "tael":_loc5_,
                     "add":_loc5_ - _loc12_
                  });
                  ReportLogUtils.send(_loc4_,"taelChangeLog");
               }
            }
            if(_loc14_ == 245)
            {
               if(_loc3_ != _loc8_.curCMP)
               {
                  _loc13_ = RolePlayerControl.getInstance().getPlayer(_loc8_.id);
                  if(_loc13_)
                  {
                     if(_loc3_ > 0)
                     {
                        _loc13_.removeEffect(Player.Effects[_loc3_]);
                     }
                     if(_loc8_.curCMP > 0)
                     {
                        _loc13_.addEffect(Player.Effects[_loc8_.curCMP],Player.Effects[_loc8_.curCMP],2);
                     }
                  }
               }
            }
            else if(_loc14_ == 252)
            {
               _loc7_ = RolePlayerControl.getInstance().getPlayer(_loc8_.id) as Player;
               if(_loc7_)
               {
                  _loc7_.drawEmoji();
               }
            }
            else if(_loc14_ == 501)
            {
               _loc7_ = RolePlayerControl.getInstance().getPlayer(_loc8_.id) as Player;
               if(_loc7_)
               {
                  _loc7_.drawExtraConsume();
               }
            }
            else if(_loc14_ == 287)
            {
               if(_loc2_ > 0)
               {
                  _loc7_ = RolePlayerControl.getInstance().getPlayer(_loc8_.id) as Player;
                  if(_loc7_)
                  {
                     NewStoryModule.getInstance().startStory(154901);
                  }
               }
            }
         }
         if(_loc10_ && staticCFG.currentFightArea == 0)
         {
            _loc10_.updateAttr(_loc14_,_loc2_);
            RoomControl.getInstance().refresh();
            TeamHallControl.getInstance().updateRoomData();
         }
         DebugTime.getInstance().startTest("setVal");
         if(_loc15_)
         {
            RoleInfoManager.updateMineAttr();
         }
         DebugTime.getInstance().showTime("setVal",true,5);
         RoleInfoManager.updateRole(_loc8_);
      }
      
      public static function selfLevelUp(param1:ByteArray) : void
      {
         GameData.me.level = param1.readUnsignedByte();
         GameData.me.nowExp = param1.readInt();
         GameData.me.maxExp = param1.readInt();
         RoleInfoManager.updateRole(GameData.me);
         RolePlayerControl.getInstance().playerLevelUpdate(GameData.me.id);
         Global.g_LocalEvents.dispatchEvent(new GameEvent("GAME_CLOSE_MAPDIALOG"));
         BackpackControl.getInstance().setExpandButtonVisible();
      }
      
      public static function otherLevelUp(param1:ByteArray) : void
      {
         var _loc3_:int = int(param1.readUnsignedInt());
         var _loc2_:int = int(param1.readUnsignedInt());
         RolePlayerControl.getInstance().playerLevelUpdate(_loc3_);
      }
      
      public static function onExpInfo(param1:ByteArray) : void
      {
         var _loc5_:int = int(param1.readUnsignedInt());
         var _loc4_:int = int(param1.readUnsignedInt());
         var _loc6_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc3_:PlayerData = GameData.me;
         _loc3_.maxExp = _loc4_;
         _loc3_.nowExp = _loc5_;
         ShortcutControl.getInstance().updateExp();
         _loc3_.competeLevel = _loc6_;
         _loc3_.competeExp = _loc2_;
      }
      
      public static function onSetSouna(param1:ByteArray) : void
      {
         var _loc3_:int = int(param1.readUnsignedInt());
         var _loc2_:PlayerData = GameData.me;
         _loc2_.vipSuona = _loc3_;
      }
      
      public static function playerMove(param1:ByteArray) : void
      {
         var _loc2_:MoveData = new MoveData();
         _loc2_.id = ByteArrayUtils.readID(param1);
         if(GameData.g_id == _loc2_.id)
         {
            return;
         }
         _loc2_.x = param1.readInt();
         _loc2_.y = param1.readInt();
         _loc2_.h = param1.readShort();
         _loc2_.speed = param1.readInt();
         _loc2_.speedY = param1.readInt();
         _loc2_.dir = param1.readInt();
         _loc2_.panelDir = param1.readInt();
         _loc2_.actID = param1.readInt();
         RolePlayerControl.getInstance().movePlayerFromeServer(_loc2_);
      }
      
      public static function objShiftMove(param1:ByteArray) : void
      {
         var _loc4_:PlayerData = null;
         var _loc3_:MonsterData = null;
         var _loc2_:MoveData = new MoveData();
         _loc2_.id = ByteArrayUtils.readID(param1);
         _loc2_.x = param1.readInt();
         _loc2_.y = param1.readInt();
         _loc2_.h = param1.readShort();
         _loc2_.speed = param1.readInt();
         _loc2_.speedY = param1.readInt();
         _loc2_.dir = param1.readInt();
         _loc2_.panelDir = param1.readInt();
         _loc2_.actID = param1.readInt();
         if(_loc2_.id > 0)
         {
            RolePlayerControl.getInstance().movePlayerFromeServer(_loc2_,true);
            _loc4_ = GameData.g_playerList.getPlayer(_loc2_.id);
            if(_loc4_)
            {
               _loc4_.actID = 1;
            }
         }
         else
         {
            _loc3_ = GameData.g_monsterList.getMonster(_loc2_.id);
            _loc3_.x = _loc2_.x;
            _loc3_.y = _loc2_.y;
            _loc3_.dir = _loc2_.dir;
            _loc3_.actID = 1;
            _loc3_.panelDir = _loc2_.panelDir;
         }
      }
      
      public static function flyBioDead(param1:ByteArray) : void
      {
         var _loc4_:IroleData = null;
         var _loc6_:int = 0;
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readByte();
         var _loc5_:int = -1;
         if(_loc2_ > 0)
         {
            _loc5_ = param1.readShort();
         }
         else
         {
            _loc6_ = param1.readInt();
         }
         if(_loc2_ < 0)
         {
            _loc4_ = GameData.g_monsterList.getMonster(_loc2_);
            if(!_loc4_)
            {
               LogManager.logTrace("protocol.game.CallbackReceiver","flyBioDead t_deadRole is null!!! ");
               return;
            }
            _loc4_.panelDir = _loc3_;
            if(_loc6_ == 0)
            {
               AttackControl.getInstance().killMonsterFly(-1,_loc4_);
            }
            else
            {
               AttackControl.getInstance().killAllMonster(-1,_loc3_,0);
            }
         }
         else
         {
            _loc4_ = GameData.g_playerList.getPlayer(_loc2_);
            _loc4_.panelDir = _loc3_;
            AttackControl.getInstance().killPlayerFly(-1,_loc4_,_loc5_);
         }
         _loc4_.HP = 0;
      }
      
      public static function sceneDropItemPickCount(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
      }
      
      public static function sceneDropItemPicked(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc3_:SceneDropItemData = null;
         var _loc4_:PropBaseData = null;
         var _loc5_:DataChatMsg = null;
         var _loc2_:int = param1.readByte();
         while(_loc2_-- > 0)
         {
            _loc6_ = param1.readInt();
            _loc3_ = RoleDropItemControl.getInstance().removeDropItem(_loc6_);
            if(_loc3_ && _loc3_.dropType == 1)
            {
               _loc4_ = GameData.g_propList.getProp(_loc3_.actId);
               if(_loc4_)
               {
                  PromptControl.getInstance().autoDestroyText("你拾取到【" + _loc4_.name + "】x1");
                  _loc5_ = new DataChatMsg();
                  _loc5_.channelId = 5;
                  _loc5_.msgStr = "获得[" + _loc4_.name + "]x1";
                  ChatControl.getInstance().addChatMsg(_loc5_);
               }
            }
         }
      }
      
      public static function sceneAddDropItem(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:SceneDropItemData = null;
         var _loc4_:int = param1.readShort();
         if(_loc4_ > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < _loc4_)
            {
               _loc5_ = new SceneDropItemData();
               _loc5_.id = param1.readInt();
               _loc5_.actId = param1.readInt();
               _loc5_.dropType = param1.readInt();
               _loc5_.x = param1.readShort();
               _loc5_.y = param1.readShort();
               _loc5_.pickUpSoulId = param1.readInt();
               _loc5_.owner = param1.readInt();
               if(_loc5_.owner == 0 || _loc5_.owner > 0 && _loc5_.owner == GameData.me.id)
               {
                  if(_loc5_.itemId == 18569)
                  {
                     if(staticCFG.isHideScene() && !GameData.g_isClassicMode)
                     {
                        RoleDropItemControl.getInstance().addDropItem(_loc5_);
                     }
                  }
                  else
                  {
                     RoleDropItemControl.getInstance().addDropItem(_loc5_);
                  }
               }
               _loc2_++;
            }
         }
      }
      
      public static function sceneItemState(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc8_:SceneItemStateData = null;
         var _loc4_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc6_:int = param1.readByte();
         var _loc7_:int = param1.readByte();
         var _loc3_:int = param1.readShort();
         if(_loc3_ > 0)
         {
            if(_loc6_ != 2)
            {
               SkillActControl.getInstance().setDamageDelayMsgArrive(_loc4_,_loc2_);
            }
            _loc5_ = 0;
            while(_loc5_ < _loc3_)
            {
               _loc8_ = new SceneItemStateData();
               _loc8_.gid = param1.readInt();
               _loc8_.xoffset = param1.readShort();
               _loc8_.hp = param1.readInt();
               AttackControl.getInstance().playerAttackSceneItem(_loc8_,_loc2_,_loc7_,_loc6_,_loc4_);
               _loc5_++;
            }
         }
      }
      
      public static function sceneItemList(param1:ByteArray) : void
      {
         var _loc2_:* = null;
         var _loc3_:int = param1.readShort();
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            readSceneItem(param1);
            _loc4_++;
         }
         Global.g_SceneManager.updateLayer();
      }
      
      private static function sceneItemAdd(param1:ByteArray) : void
      {
         readSceneItem(param1);
         Global.g_SceneManager.updateLayer();
      }
      
      private static function sceneSoulSkinChange(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:Player = RolePlayerControl.getInstance().getPlayer(_loc2_) as Player;
         if(_loc4_)
         {
            _loc4_.data.skinItem = _loc3_;
         }
      }
      
      private static function readSceneItem(param1:ByteArray) : SceneItemData
      {
         var _loc2_:SceneItemData = new SceneItemData();
         _loc2_.id = ByteArrayUtilsForRead.readInt(param1);
         _loc2_.res_id = ByteArrayUtilsForRead.readInt(param1);
         _loc2_.x = ByteArrayUtilsForRead.readShort(param1);
         _loc2_.y = ByteArrayUtilsForRead.readShort(param1);
         RoleSceneItemControl.getInstance().addSceneItem(_loc2_);
         HitTestCampManage.addRole(_loc2_);
         return _loc2_;
      }
      
      public static function RoleAttribute(param1:ByteArray) : void
      {
         Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_MAP_SUCCESS_BEFORE_PLAYER_DATA"));
         currentRoleSimpleData = param1;
      }
      
      public static function readRoleList(param1:ByteArray) : void
      {
         var _loc5_:PlayerData = null;
         var _loc4_:PlayerData = ByteArrayUtils.readPlayerSimpleData(currentRoleSimpleData);
         GameData.me = _loc4_;
         var _loc2_:int = ByteArrayUtils.readNum(param1);
         LogManager.logTrace("protocol.game.CallbackReceiver"," 读取场景内玩家个数：",_loc2_);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc5_ = ByteArrayUtils.readPlayerSimpleData(param1);
            RolePlayerControl.getInstance().addPlayer(_loc5_);
            RoleInfoManager.updateRole(_loc5_);
            PKControl.getInstance().updateProfile(_loc5_);
            _loc3_++;
         }
         Global.g_NetEvents.dispatchEvent(new GameEvent("gameInit",GameData.me.mapID));
         Global.g_LocalEvents.dispatchEvent(new GameEvent("SKILL_POINT_CHANGE",staticCFG.SKILL_POINT));
         Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_PLAYER_DETAIL_DATA",LogOnData.gID));
      }
      
      public static function oplayerEnterAOI(param1:ByteArray) : void
      {
         var _loc2_:PlayerData = ByteArrayUtils.readOtherPlayerData(param1,true);
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.mapID = MapControl.getInstance().mapData.id;
         RolePlayerControl.getInstance().addPlayer(_loc2_);
         RoleInfoManager.updateRole(_loc2_);
         Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_PLAYER_DETAIL_DATA",LogOnData.gID));
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("brocastTeamleader"));
      }
      
      public static function oplayerEnterAOIEx(param1:ByteArray) : void
      {
         var _loc2_:PlayerData = ByteArrayUtils.readOtherPlayerData(param1,false);
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.mapID = MapControl.getInstance().mapData.id;
         RolePlayerControl.getInstance().addPlayer(_loc2_);
         RoleInfoManager.updateRole(_loc2_);
         Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_PLAYER_DETAIL_DATA",LogOnData.gID));
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("brocastTeamleader"));
      }
      
      public static function playerLeaveAOI(param1:ByteArray) : void
      {
         var _loc3_:int = int(param1.readUnsignedInt());
         var _loc2_:PlayerData = null;
         if(_loc3_ == GameData.g_id)
         {
            return;
         }
         if(!RolePlayerControl.getInstance().removePlayer(_loc3_))
         {
            return;
         }
         ObstacleMonsterController.getInstance().checkGameEnd();
      }
      
      public static function monsterLeaveAOI(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:Monster = RoleMonsterControl.getInstance().getMonster(_loc2_) as Monster;
         trace("monsterLeaveAOI删除一个怪物！！ID：[",_loc2_,"]");
         if(!RoleMonsterControl.getInstance().removeMonster(_loc2_))
         {
            trace("monsterLeaveAOI删除怪物失败ID：[",_loc2_,"]");
            return;
         }
         if(staticCFG.GameArea == 2 && RoleMonsterControl.getInstance().allMonsterBeKilled())
         {
            if(MapGridControl.getInstance().transportNum != 0)
            {
               BossPointArrow.getBossPointArrow().start();
            }
            Global.g_LocalEvents.dispatchEvent(new Event("monster_die"));
         }
      }
      
      public static function objLeaveAOI(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         RoleDropItemControl.getInstance().removeDropItem(_loc2_);
         trace("objLeaveAOI",_loc2_);
      }
      
      public static function forceSyncPos(param1:ByteArray) : void
      {
         var _loc2_:MoveData = new MoveData();
         _loc2_.id = param1.readUnsignedInt();
         _loc2_.x = param1.readShort();
         _loc2_.y = param1.readShort();
         _loc2_.h = param1.readShort();
         _loc2_.speed = param1.readShort();
         _loc2_.speedY = param1.readShort();
         _loc2_.dir = GameData.me.dir;
         _loc2_.panelDir = GameData.me.panelDir;
         _loc2_.actID = GameData.me.actID;
         RolePlayerControl.getInstance().movePlayerFromeServer(_loc2_,true);
      }
      
      public static function monsterEnter(param1:ByteArray) : void
      {
         PassControl.getInstance().monsterEnter();
         var _loc3_:int = param1.readInt();
         var _loc2_:MonsterData = RoleMonsterControl.getInstance().getStoreData(_loc3_);
         _loc2_.id = _loc3_;
         _loc2_ = ByteArrayUtils.readEnemyData(param1,_loc2_);
         RoleMonsterControl.getInstance().addMonster(_loc2_);
         Global.g_sceneMonsterCount++;
         MapSwitchControl.getInstance().doSomethingAfterRecieveMonsterList(Global.g_sceneMonsterCount);
      }
      
      public static function monsterMove(param1:ByteArray) : void
      {
         var _loc2_:Array = [];
         _loc2_.push(param1.readInt());
         _loc2_.push(param1.readInt());
         _loc2_.push(param1.readInt());
         _loc2_.push(param1.readShort());
         _loc2_.push(param1.readShort());
         _loc2_.push(param1.readByte());
         _loc2_.push(param1.readByte());
         _loc2_.push(param1.readByte());
         _loc2_.push(param1.readByte());
         _loc2_.push(param1.readInt());
         RoleMonsterControl.getInstance().enemyMove(_loc2_);
      }
      
      public static function monsterList(param1:ByteArray) : void
      {
         var _loc2_:MonsterData = null;
         var _loc3_:int = 0;
         var _loc5_:int = int(param1.readUnsignedByte());
         var _loc4_:int = 0;
         while(_loc4_ < _loc5_)
         {
            _loc3_ = param1.readInt();
            _loc2_ = RoleMonsterControl.getInstance().getStoreData(_loc3_);
            _loc2_.id = _loc3_;
            _loc2_ = ByteArrayUtils.readEnemyData(param1,_loc2_);
            RoleMonsterControl.getInstance().addMonster(_loc2_);
            _loc4_++;
         }
         Global.g_sceneMonsterCount = _loc5_;
         if(!staticCFG.isCommonArea())
         {
            MapSwitchControl.getInstance().doSomethingAfterRecieveMonsterList(_loc5_);
         }
         RoleInfoManager.onMonsterEnter(_loc2_);
         RoleMonsterControl.getInstance().clearAllRestore();
      }
      
      public static function receiveGuideStep(param1:ByteArray) : void
      {
      }
      
      private static function onSyncCount(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 15:
               staticCFG.count_EnergyBuy = _loc2_;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("counter_energy_change"));
               break;
            case 12:
               staticCFG.count_ExChange = _loc2_;
               break;
            case 11:
               staticCFG.count_Hunter = _loc2_;
               break;
            case 2:
               NormalPassData.gamePoint = _loc2_;
               break;
            case 1:
               GameData.me.daliyMail = _loc2_;
               break;
            case 4:
               GameData.me.vipReward = _loc2_;
               break;
            case 5:
               GameData.me.vipRevival = _loc2_;
               break;
            case 3:
               GPControl.getInstance().receiveVipDays(_loc2_);
               break;
            case 6:
               GameData.me.vipSuona = _loc2_;
               break;
            case 7:
               GPControl.getInstance().receiveVipPower(_loc2_);
               break;
            case 8:
               GameData.me.nowVit = _loc2_;
               GameData.me.maxVit = _loc3_;
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("VIT_CHANGE"));
               break;
            case 1000:
            case 2000:
            case 3000:
            case 4000:
            case 5000:
            case 6000:
            case 7000:
            case 8000:
               staticCFG.count_OrbmentBag[_loc4_] = _loc2_;
               break;
            case 16:
               GPTimeOverControl.getInstance().expireDay = _loc2_;
               GPTimeOverControl.getInstance().tryOpenResearch();
               break;
            default:
               UnitedNationsModule.getInstance().limit_buy[_loc4_] = _loc2_;
         }
         trace("sync count: ",_loc4_," ",_loc2_," ",_loc3_);
      }
      
      public static function onServerCallUseSkill(param1:ByteArray) : void
      {
         var _loc8_:SkillData = null;
         var _loc5_:MonsterData = null;
         var _loc12_:int = int(param1.readUnsignedInt());
         var _loc2_:int = int(param1.readUnsignedInt());
         var _loc6_:SkillData = GameData.g_skillAll.getSkill(_loc2_);
         var _loc9_:int = param1.readInt();
         var _loc11_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         var _loc3_:int = param1.readByte();
         var _loc7_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         if(_loc12_ > 0)
         {
            if(_loc12_ == GameData.g_id)
            {
               GameData.me.x = _loc9_;
               GameData.me.y = _loc11_;
               GameData.me.h = _loc10_;
               GameData.me.panelDir = _loc3_;
               GameData.me.HP = _loc7_;
               GameData.me.MP = _loc4_;
               _loc8_ = _loc6_.clone();
               _loc8_.castByServer = true;
               SkillMeActControl.getInstance().castSkillFromServer(_loc8_);
            }
         }
         else
         {
            _loc5_ = GameData.g_monsterList.getMonster(_loc12_);
            _loc5_.x = _loc9_;
            _loc5_.y = _loc11_;
            _loc5_.h = _loc10_;
            _loc5_.panelDir = _loc3_;
            _loc5_.HP = _loc7_;
            _loc5_.MP = _loc4_;
            SkillActControl.getInstance().actSkill(_loc6_,_loc5_);
         }
      }
      
      public static function monsterEscapeAOI(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc4_:Monster = RoleMonsterControl.getInstance().getMonster(_loc3_) as Monster;
         if(_loc4_ == null || _loc4_.data == null)
         {
            return;
         }
         PromptControl.getInstance().debugText("monsterEscapeAOI逃跑一个怪物！！ID：[" + _loc3_ + "]");
         var _loc2_:MonsterInfo = _loc4_.monsterInfo;
         if(_loc2_ != null && _loc2_.isEscape == 1)
         {
            EscapeMonsterController.instance.addMonster(_loc4_.data,_loc4_.data.x + 1200);
         }
         if(!RoleMonsterControl.getInstance().removeMonster(_loc3_))
         {
            PromptControl.getInstance().debugText("monsterEscapeAOI逃跑怪物失败ID：[" + _loc3_ + "]");
            return;
         }
      }
      
      private static function monsterAppearAOI(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         RoleMonsterControl.getInstance().appearMonster(_loc2_);
      }
      
      public static function receivePassSweep(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc5_:PropBaseData = null;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc7_:String = null;
         var _loc10_:int = 0;
         var _loc4_:Array = null;
         var _loc11_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         switch(_loc11_)
         {
            case 0:
               _loc3_ = [];
               _loc7_ = "";
               _loc10_ = 0;
               while(_loc10_ < _loc8_)
               {
                  _loc6_ = param1.readInt();
                  _loc9_ = param1.readInt();
                  _loc5_ = GameData.g_propList.getProp(_loc6_);
                  if(_loc5_)
                  {
                     _loc5_.curHeapNum = _loc9_;
                     _loc7_ = _loc7_ + _loc5_.name + "x" + _loc9_ + "、";
                  }
                  _loc3_.push(_loc5_);
                  _loc10_++;
               }
               PromptControl.getInstance().autoDestroyText("扫荡成功");
               AchieveRewardControl.getInstance().openInfoPanel(_loc3_);
               _loc4_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "passId":_loc2_,
                  "reward":_loc7_
               });
               ReportLogUtils.send(_loc4_,"passSweepResult");
               PracticeTowerControl.getInstance().practiceTowerPanel.hideSweepPanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("副本无法扫荡");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("该副本未通关");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("扫荡劵不足");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("活力不足");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("副本次数不足");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("扫荡失败" + _loc11_);
         }
      }
   }
}

