package net.protocol.map
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.AchieveRewardControl;
   import control.RenderControl;
   import control.data.DataActionControl;
   import control.data.DataMapControl;
   import control.map.MapControl;
   import control.map.MapTransportControl;
   import control.obstacleMonster.ObstacleMonsterController;
   import control.pass.PassControl;
   import control.pass.alive.AlivePanelControl;
   import control.player.RolePlayerControl;
   import control.player.RoleSceneEffectControl;
   import control.player.me.SkillMeActControl;
   import control.room.RoomControl;
   import data.ActionData;
   import data.GameData;
   import data.ServerList;
   import data.map.MapData;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import event.LocalEvent;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import net.Gateway;
   import render.IRenderItem;
   import render.item.SceneEffect;
   import render.role.Player;
   import ui.backpack.BackpackControl;
   import ui.log.LogManager;
   import ui.map.BossPointArrow;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "net.protocol.map.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(793,ntfTeleport);
         Gateway.register(28724,showTransport);
         Gateway.register(835,otherPlayerEndGame);
         Gateway.register(5741,onGetCreditData);
         Gateway.register(839,onAssistFightData);
         Gateway.register(5743,onHallCreditData);
         Gateway.register(8992,onFireWordsBrocast);
         Gateway.register(8994,onNewYearGreeting);
         Gateway.register(8995,onRedPacketStatus);
         Gateway.register(8997,onRedPacketPick);
         Gateway.register(9132,onSendFriendItemBrocast);
      }
      
      private static function onSendFriendItemBrocast(param1:ByteArray) : void
      {
         var _loc4_:IRenderItem = null;
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         if(staticCFG.isHideScene())
         {
            if(GameData.me.id == _loc3_ || GameData.me.id == _loc2_)
            {
               _loc4_ = new SceneEffect(Global.g_ResourcesManager,DataActionControl.getInstance(),60003);
               RenderControl.getInstance().addItem(_loc4_);
               _loc4_.x = 535;
               _loc4_.y = 360;
               Global.g_SceneManager.addChildToScene(_loc4_,10);
            }
            else
            {
               MapControl.getInstance().playGiveGiftEffect();
            }
         }
      }
      
      private static function onRedPacketStatus(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         if(_loc2_ != MapControl.getInstance().redPacketStatus)
         {
            MapControl.getInstance().redPacketStatus = _loc2_;
            MapControl.getInstance().handlerRedPacketEffect();
         }
      }
      
      private static function onRedPacketPick(param1:ByteArray) : void
      {
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"_ret"));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"_drop_objid"));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1,"_pick_type"));
         switch(_loc4_)
         {
            case 25:
               PromptControl.getInstance().autoDestroyText("今天拾取礼包个数已到上限");
               break;
            case 11:
               PromptControl.getInstance().autoDestroyText("礼包已被拾取");
               break;
            case 12:
               PromptControl.getInstance().autoDestroyText("不在礼包旁边");
               break;
            case 13:
               PromptControl.getInstance().autoDestroyText("已经在拾取这个礼包");
               break;
            case 15:
               PromptControl.getInstance().autoDestroyText("今日拾取礼包次数已达上限");
               break;
            case 0:
               if(_loc2_ == 1)
               {
                  PromptControl.getInstance().autoDestroyText("开始读条");
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("捡到礼包咯~");
               }
         }
      }
      
      public static function onFireWordsBrocast(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc11_:ActionData = null;
         var _loc13_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         _loc6_ = 0;
         var _loc12_:int = 0;
         var _loc5_:Number = NaN;
         var _loc10_:Point = null;
         var _loc2_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         if(GameData.me && GameData.me.id == _loc2_)
         {
            _loc3_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "itemId":_loc4_
            });
            ReportLogUtils.send(_loc3_,"fireWordsBrocast");
            BackpackControl.getInstance().closePanelBackpack();
         }
         var _loc9_:Player = RolePlayerControl.getInstance().getPlayer(_loc2_) as Player;
         if(_loc9_)
         {
            _loc11_ = DataActionControl.getInstance().getActionData("ACT_movie",-1,60001);
            _loc13_ = 120;
            if(_loc11_)
            {
               switch(_loc4_ - 18562)
               {
                  case 0:
                     _loc8_ = _loc9_.data.x + _loc9_.data.panelDir * _loc13_;
                     _loc7_ = _loc9_.data.y + 25;
                     RoleSceneEffectControl.getInstance().addEffectItem(60001,_loc8_ - _loc11_.m_x * _loc9_.data.panelDir,_loc7_,_loc9_.data.panelDir,3);
                     break;
                  case 1:
                     _loc6_ = 0;
                     while(_loc6_ < 3)
                     {
                        _loc8_ = _loc9_.data.x + _loc9_.data.panelDir * _loc13_ * (_loc6_ + 1);
                        _loc7_ = _loc9_.data.y + 25;
                        RoleSceneEffectControl.getInstance().addEffectItem(60001,_loc8_ - _loc11_.m_x * _loc9_.data.panelDir,_loc7_,_loc9_.data.panelDir,3);
                        _loc6_++;
                     }
                     break;
                  case 2:
                     _loc13_ = 170;
                     _loc6_ = 0;
                     while(_loc6_ < 8)
                     {
                        _loc12_ = _loc6_ * 45;
                        trace("angle = " + _loc12_);
                        _loc5_ = _loc12_ * 3.141592653589793 / 180;
                        _loc10_ = new Point(_loc13_ * Math.cos(_loc5_),_loc13_ * Math.sin(_loc5_));
                        _loc8_ = _loc9_.data.x + _loc10_.x;
                        _loc7_ = _loc9_.data.y + _loc10_.y + 25;
                        if(_loc7_ < _loc9_.data.y)
                        {
                           RoleSceneEffectControl.getInstance().addEffectItem(60001,_loc8_ - _loc11_.m_x * _loc9_.data.panelDir,_loc7_,_loc9_.data.panelDir,2);
                        }
                        else
                        {
                           RoleSceneEffectControl.getInstance().addEffectItem(60001,_loc8_ - _loc11_.m_x * _loc9_.data.panelDir,_loc7_,_loc9_.data.panelDir,3);
                        }
                        _loc6_++;
                     }
               }
            }
         }
      }
      
      public static function onNewYearGreeting(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:PropBaseData = null;
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               if(GameData.me)
               {
                  PromptControl.getInstance().autoDestroyText("领取成功，今日剩余拜年红包次数" + _loc3_ + "次");
                  GameData.me.newYearActReward = _loc3_;
                  _loc2_ = new Array({
                     "lineId":ServerList.lineId,
                     "pid":GameData.me.id.toString(),
                     "name":GameData.me.name,
                     "time":CommonUtils.getTimeDesc(),
                     "server":CommonUtils.getServerDesc(),
                     "itemId":_loc4_,
                     "leftCount":_loc3_
                  });
                  ReportLogUtils.send(_loc2_,"newYearActReward");
                  _loc5_ = GameData.g_propList.getProp(_loc4_);
                  AchieveRewardControl.getInstance().openOneInfoPanel(_loc5_);
               }
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("今日领取拜年红包次数已达上限");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("无专属拜年动作");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc6_);
         }
      }
      
      public static function onGetCreditData(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         if(GameData.me)
         {
            GameData.me.credit = _loc2_;
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("UPDATE_COMPETE_LEVEL"));
         }
      }
      
      public static function onAssistFightData(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         if(GameData.me)
         {
            GameData.me.assistFight = _loc2_;
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("UPDATE_ASSIST_FIGHT_CHANGE"));
         }
      }
      
      public static function onHallCreditData(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         if(GameData.me)
         {
            GameData.me.credit = _loc4_;
            Global.g_LocalEvents.dispatchEvent(new LocalEvent("UPDATE_COMPETE_LEVEL"));
         }
         switch(_loc2_)
         {
            case 0:
               _loc3_ = new Array({
                  "serverid":ServerList.lineId,
                  "fightType":RoomControl.getInstance().stateData.roomType,
                  "fightid":ServerList.gameserToken,
                  "mapid":MapControl.getInstance().mapData.id,
                  "credit":_loc4_,
                  "uroleid":GameData.me.id,
                  "time":DateManage.getInstance().getReportTime().time,
                  "server":CommonUtils.getServerDesc()
               });
               ReportLogUtils.send(_loc3_,"roleCredit");
         }
      }
      
      public static function showTransport(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         if(MapControl.getInstance().mapData.isTDInstance && !PassControl.getInstance().showBossArrow)
         {
            return;
         }
         if(MapControl.getInstance().mapData.isParkourInstance)
         {
            ObstacleMonsterController.getInstance().teleport = _loc2_;
            return;
         }
         MapTransportControl.getInstance().showTransport(_loc2_);
         BossPointArrow.getBossPointArrow().start();
      }
      
      public static function ntfTeleport(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc4_:Array = null;
         var _loc3_:int = int(GameData.me.mapID);
         GameData.g_fromSceneToHere = _loc3_;
         GameData.me.mapID = param1.readUnsignedInt();
         var _loc2_:MapData = DataMapControl.getInstance().getMapData(_loc3_);
         var _loc6_:MapData = DataMapControl.getInstance().getMapData(GameData.me.mapID);
         AlivePanelControl.getInstance().closeSos();
         Global.g_SceneManager.clearUpLayer();
         if(_loc2_ == null)
         {
            LogManager.logTrace("net.protocol.map.CallbackReceiver","不能支持的类型。oldMD ERROR.");
            return;
         }
         if(_loc6_ == null)
         {
            LogManager.logTrace("net.protocol.map.CallbackReceiver","不能支持的类型。oldMD ERROR.");
            return;
         }
         GameData.me.x = param1.readUnsignedInt();
         GameData.me.y = param1.readUnsignedInt();
         Global.g_hasMoveMeByTween = true;
         PassControl.getInstance().isSendNextPass = false;
         Global.g_Stage.frameRate = 29;
         GameData.me.pauseTime = 0;
         if(_loc2_.type == 2)
         {
            if(_loc6_.type == 1)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_INSTANCE_TO_CITY_SUCCESS",GameData.me.mapID));
            }
            else if(_loc6_.type == 2)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_INSTANCE_TO_INSTANCE_SUCCESS",GameData.me.mapID));
            }
            else if(_loc6_.type == 8)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_INSTANCE_TO_COMMON_SUCCESS",GameData.me.mapID));
            }
            else
            {
               LogManager.logTrace("net.protocol.map.CallbackReceiver","不能支持的类型。SCENE_TYPE_INSTANCE");
            }
         }
         else if(_loc2_.type == 1)
         {
            if(_loc6_.type == 2)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_CITY_TO_INSTANCE_SUCCESS",GameData.me.mapID));
            }
            else if(_loc6_.type == 1)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_CITY_TO_CITY_SERVER",GameData.me.mapID));
            }
            else if(_loc6_.type == 3)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_CITY_TO_PK_SUCCESS",GameData.me.mapID));
            }
            else if(_loc6_.type == 5)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_CITY_TO_TD_SUCCESS",GameData.me.mapID));
            }
            else if(_loc6_.type == 8)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_CITY_TO_COMMON_SUCCESS",GameData.me.mapID));
            }
            else
            {
               LogManager.logTrace("net.protocol.map.CallbackReceiver","不能支持的类型。SCENE_TYPE_CITY");
            }
         }
         else if(_loc2_.type == 3)
         {
            if(_loc6_.type == 1)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_PK_TO_CITY_SUCCESS",GameData.me.mapID));
            }
            else
            {
               LogManager.logTrace("net.protocol.map.CallbackReceiver","不能支持的类型。SCENE_TYPE_PK");
            }
         }
         else if(_loc2_.type == 5)
         {
            if(_loc6_.type == 1)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_TD_TO_CITY_SUCCESS",GameData.me.mapID));
            }
            else
            {
               LogManager.logTrace("net.protocol.map.CallbackReceiver","不能支持的类型。SCENE_TYPE_PK");
            }
         }
         else if(_loc2_.type == 8)
         {
            if(_loc6_.type == 1)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_COMMON_TO_CITY_SUCCESS",GameData.me.mapID));
            }
            else if(_loc6_.type == 2)
            {
               Global.g_NetEvents.dispatchEvent(new GameEvent("GAME_SWITCH_COMMON_TO_INSTANCE_SUCCESS",GameData.me.mapID));
            }
            else
            {
               LogManager.logTrace("net.protocol.map.CallbackReceiver","不能支持的类型。SCENE_TYPE_PK");
            }
         }
         else
         {
            LogManager.logTrace("net.protocol.map.CallbackReceiver","不能支持的类型。TYPE ERROR.");
         }
         var _loc5_:Boolean = _loc6_.type == 2 || _loc6_.type == 3 || _loc6_.type == 5;
         if(_loc5_)
         {
            SkillMeActControl.getInstance().checkMeSkillCdAddBuff(true);
            if(_loc6_.type == 3)
            {
               _loc7_ = RoomControl.getInstance().stateData.roomType;
               _loc4_ = RoomControl.getInstance().frame60State;
               if(_loc7_ == 18 && _loc4_[0] == 1 || _loc7_ == 54 && _loc4_[1] == 1)
               {
                  Global.g_Stage.frameRate = 59;
               }
            }
         }
      }
      
      private static function otherPlayerEndGame(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         ObstacleMonsterController.getInstance().somebodyEndGame(_loc2_);
      }
   }
}

