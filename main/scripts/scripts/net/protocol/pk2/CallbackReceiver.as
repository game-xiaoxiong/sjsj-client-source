package net.protocol.pk2
{
   import cfg.staticCFG;
   import control.compete.CompeteModule;
   import control.compete.CompeteViewControl;
   import control.room.PK2Control;
   import control.room.PK2KillCount;
   import control.room.RoomControl;
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.profile.FightUIControl;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.HashMap;
   import utils.ReportLogUtils;
   
   public final class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.pk2.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5916,receivePK2Start);
         Gateway.register(5918,receivePK2Stop);
         Gateway.register(5910,onPK2Enter);
         Gateway.register(5911,onLoadResSuccess);
         Gateway.register(5912,onPK2Start);
         Gateway.register(5913,onPK2End);
         Gateway.register(5914,onPK2Exception);
         Gateway.register(5923,onPK2KillCount);
         Gateway.register(5924,receivePK2Reward);
         Gateway.register(5929,onPlayerRebirth);
         Gateway.register(5932,receivePK2DeathCount);
         Gateway.register(5933,receivePK2DamOutput);
      }
      
      public static function onPK2Enter(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc2_:PlayerData = null;
         var _loc5_:Array = null;
         var _loc7_:Array = [];
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc2_ = readPlayerInfo(param1);
            if(!_loc4_[_loc2_.social])
            {
               _loc4_[_loc2_.social] = [];
            }
            (_loc4_[_loc2_.social] as Array).push(_loc2_);
            if(GameData.me.social != _loc2_.social)
            {
            }
            _loc6_++;
         }
         if(staticCFG.isPK2Compete)
         {
            for each(_loc5_ in _loc4_)
            {
               if(_loc5_.length < 2)
               {
                  _loc5_.length = 2;
               }
               _loc7_ = _loc7_.concat(_loc5_);
            }
            PK2Control.getInstance().receiveEnterPK2(_loc7_);
         }
         else if(staticCFG.isPK3Compete)
         {
            for each(_loc5_ in _loc4_)
            {
               if(_loc5_.length < 3)
               {
                  _loc5_.length = 3;
               }
               _loc7_ = _loc7_.concat(_loc5_);
            }
            PK2Control.getInstance().receiveEnterPK2(_loc7_);
         }
         PK2Control.getInstance().socialList = _loc4_;
         FightUIControl.getInstance().setProfileVisible(true);
      }
      
      private static function readPlayerInfo(param1:ByteArray) : PlayerData
      {
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:PlayerData = new PlayerData();
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:String = ByteArrayUtilsForRead.readUTF(param1);
         _loc2_.objId = _loc6_;
         _loc2_.id = _loc3_;
         _loc2_.name = _loc5_;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            _loc9_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc2_.updateAttr(_loc9_,_loc8_);
            _loc7_++;
         }
         return _loc2_;
      }
      
      public static function onLoadResSuccess(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         PK2Control.getInstance().receiveLoadResSuccess(_loc2_);
      }
      
      public static function onPK2Start(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         PK2Control.getInstance().receivePK2Start();
      }
      
      public static function onPK2End(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         PK2Control.getInstance().receivePK2End(_loc2_);
      }
      
      public static function onPK2Exception(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         PK2Control.getInstance().receivePK2Exception();
      }
      
      public static function onPK2KillCount(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:PK2KillCount = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc11_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc3_)
         {
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc11_[_loc8_] = _loc2_;
            _loc7_++;
         }
         var _loc9_:Array = [];
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc7_ = 0;
         while(_loc7_ < _loc10_)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = PK2Control.getInstance().getKillCountByObjId(_loc5_);
            _loc6_.killCount = ByteArrayUtilsForRead.readInt(param1);
            _loc6_.killTotal = ByteArrayUtilsForRead.readInt(param1);
            _loc6_.killMax = ByteArrayUtilsForRead.readInt(param1);
            _loc6_.undead = ByteArrayUtilsForRead.readInt(param1);
            if(_loc5_ == _loc4_)
            {
               _loc6_.isFirstBlood = true;
            }
            else
            {
               _loc6_.isFirstBlood = false;
            }
            _loc7_++;
         }
         PK2Control.getInstance().receiveKillCount(_loc11_);
      }
      
      public static function receivePK2Start(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc2_.toString())
         {
            case "1":
               RoomControl.getInstance().receiveStartMatch();
               break;
            case "0":
               PromptControl.getInstance().debugText("不应该存在的返回值 0");
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("你不是房主，无法开始匹配");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("你没有创建2V2房间");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("你的组员没有准备，无法开始匹配");
               break;
            case "-4":
               PromptControl.getInstance().autoDestroyText("活动未开启。");
               break;
            case "-6":
               PromptControl.getInstance().debugText("PK频道没有配置");
         }
      }
      
      public static function receivePK2Stop(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc2_ - 1)
         {
            case 0:
               RoomControl.getInstance().receiveCancelMatch();
               break;
            default:
               PromptControl.getInstance().debugText("2V2取消匹配未知错误:" + _loc2_);
         }
      }
      
      private static function receivePK2Reward(param1:ByteArray) : void
      {
         var _loc9_:String = null;
         var _loc12_:int = 0;
         var _loc14_:int = 0;
         var _loc13_:int = 0;
         var _loc4_:int = 0;
         var _loc11_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:PlayerData = null;
         var _loc5_:PlayerData = null;
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         if(_loc7_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("平局");
            return;
         }
         if(staticCFG.isPK3Compete)
         {
            CompeteModule.getInstance().setType(12);
         }
         else
         {
            CompeteModule.getInstance().setType(11);
         }
         if(CompeteModule.getInstance().competeEvaluateData)
         {
            CompeteModule.getInstance().competeEvaluateData.clear();
         }
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc10_-- > 0)
         {
            _loc12_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc14_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc13_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc11_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = PK2Control.getInstance().getPlayerByObjId(_loc12_);
            if(_loc8_)
            {
               trace("收到玩家PK评价信息：" + _loc8_.name);
               _loc5_ = GameData.g_playerList.getPlayer(_loc8_.id);
               if(_loc5_)
               {
                  _loc3_ = _loc5_.social == _loc7_ ? 0 : 1;
                  _loc5_.competeExp = _loc14_;
               }
               CompeteModule.getInstance().getPKEvaluate(_loc3_,_loc8_.id,0,0,_loc13_,0,0,0,0,_loc4_,_loc11_,_loc6_,_loc12_);
            }
            _loc9_ += " _objId:" + _loc12_ + "_curExp:" + _loc14_ + "_baseExp:" + _loc13_ + "_buffAddedExp:" + _loc4_ + "_PKKingInteger:" + _loc11_ + "_PKKingValue:" + _loc6_ + " _player:" + _loc8_.id + "_result:" + _loc3_ + "|";
         }
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "_winCamp":_loc7_,
            "Decs":_loc9_
         });
         ReportLogUtils.send(_loc2_,"receivePK2Reward");
      }
      
      private static function onPlayerRebirth(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         PK2Control.getInstance().receivePlayerRebirth(_loc2_,_loc3_,_loc4_);
      }
      
      private static function receivePK2DeathCount(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:PK2KillCount = null;
         PromptControl.getInstance().debugText("刷新人头数");
         var _loc5_:HashMap = ByteArrayUtils.readHashMapEx(param1);
         for(var _loc2_ in _loc5_.content)
         {
            _loc4_ = _loc2_;
            _loc3_ = PK2Control.getInstance().getKillCountByObjId(_loc4_);
            _loc3_.deadCount = _loc5_.getValue(_loc4_);
         }
      }
      
      private static function receivePK2DamOutput(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc3_:PK2KillCount = null;
         var _loc5_:HashMap = new HashMap();
         PromptControl.getInstance().debugText("刷新最好伤害");
         var _loc7_:HashMap = ByteArrayUtils.readHashMapEx(param1,2,2,2);
         var _loc4_:HashMap = ByteArrayUtils.readHashMapEx(param1,2,2,2);
         updateDamageHashMap(_loc5_,_loc7_);
         updateDamageHashMap(_loc5_,_loc4_);
         for(var _loc2_ in _loc5_.content)
         {
            _loc3_ = PK2Control.getInstance().getKillCountByObjId(_loc2_);
            _loc3_.totalDamage = _loc5_.getValue(_loc2_);
         }
         CompeteViewControl.getInstance().needUpdate3V3();
      }
      
      private static function updateDamageHashMap(param1:HashMap, param2:HashMap) : void
      {
         for(var _loc3_ in param2.content)
         {
            if(param1.getValue(_loc3_))
            {
               param1.put(_loc3_,param2.getValue(_loc3_) + param1.getValue(_loc3_));
            }
            else
            {
               param1.put(_loc3_,param2.getValue(_loc3_));
            }
         }
      }
   }
}

