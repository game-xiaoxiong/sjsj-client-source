package net.protocol.compete
{
   import control.compete.CompeteModule;
   import control.compete.CompeteViewControl;
   import control.player.RolePlayerControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import func.PKRace.PKRaceControl;
   import net.Gateway;
   import render.role.Player;
   import ui.activity.PromptMsgCanCallBack;
   import ui.pkkingevaluate.PKKingEvaluateControl;
   import ui.profile.RoleInfoManager;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(28706,receive1V1Prepare);
         Gateway.register(28707,receive1V1Start);
         Gateway.register(28708,receive1V1Result);
         Gateway.register(28709,receive1V1Exception);
         Gateway.register(28710,receive1V1Offline);
         Gateway.register(28714,receiveGetRewardFail);
         Gateway.register(28715,receivePlayer1V1Reward);
         Gateway.register(28722,onPKEvaluate);
         Gateway.register(317,receivePKLevelUp);
         Gateway.register(28730,onOtherLoginPK);
         Gateway.register(28735,onReceiveIsPKOpen);
         Gateway.register(28765,onAudienceEnter);
         Gateway.register(5937,onPKDanData);
         Gateway.register(5939,onPKDanReward);
         Gateway.register(8682,onPKDanExchangeRes);
         Gateway.register(5942,onPKDanUseProtect);
         Gateway.register(28832,onFairRaceEvaluate);
      }
      
      public static function onFairRaceEvaluate(param1:ByteArray) : void
      {
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         CompeteViewControl.getInstance().updateFairRaceScore(_loc5_,_loc6_,_loc2_,_loc4_,_loc7_,_loc3_);
      }
      
      public static function onAudienceEnter(param1:ByteArray) : void
      {
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         CompeteModule.getInstance().receiveAudienceEnter(_loc4_,_loc5_,_loc3_,_loc2_);
      }
      
      public static function receive1V1Prepare(param1:ByteArray) : void
      {
         trace("【receive1V1Prepare】");
         var _loc2_:int = int(ByteArrayUtilsForRead.readByte(param1));
         CompeteModule.getInstance().receivePrepare(_loc2_);
      }
      
      public static function receive1V1Start(param1:ByteArray) : void
      {
         var _loc9_:int = 0;
         var _loc14_:int = 0;
         var _loc10_:Array = null;
         var _loc3_:Array = null;
         var _loc15_:Array = null;
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         trace("【receive1V1Start】");
         var _loc13_:int = int(ByteArrayUtilsForRead.readByte(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         CompeteModule.getInstance().receiveStart(_loc13_,_loc5_);
         if(RoomControl.getInstance().checkInWheelRoom())
         {
            _loc9_ = int(ByteArrayUtilsForRead.readByte(param1));
            _loc14_ = int(ByteArrayUtilsForRead.readByte(param1));
            PKRaceControl.getInstance().setWarSoulIndex(_loc9_,_loc14_);
            RoleInfoManager.setWarSoulIndex(_loc9_,_loc14_);
         }
         else if(RoomControl.getInstance().checkInRoomType(53))
         {
            _loc10_ = [];
            _loc3_ = [];
            _loc15_ = [];
            _loc4_ = [];
            _loc7_ = 0;
            while(_loc7_ < 3)
            {
               _loc10_[_loc7_] = ByteArrayUtilsForRead.readInt(param1);
               _loc3_[_loc7_] = ByteArrayUtilsForRead.readByte(param1);
               _loc7_++;
            }
            _loc8_ = 0;
            while(_loc8_ < 3)
            {
               _loc15_[_loc8_] = ByteArrayUtilsForRead.readInt(param1);
               _loc4_[_loc8_] = ByteArrayUtilsForRead.readByte(param1);
               _loc8_++;
            }
            RoleInfoManager.setBalanceSoulArr(_loc13_,_loc10_,_loc3_,_loc15_,_loc4_);
         }
         var _loc11_:Player = RolePlayerControl.getInstance().getPlayer(_loc6_) as Player;
         if(_loc11_)
         {
            _loc11_.showDaShen();
         }
         var _loc12_:Player = RolePlayerControl.getInstance().getPlayer(_loc2_) as Player;
         if(_loc12_)
         {
            _loc12_.showDaShen();
         }
      }
      
      public static function receive1V1Result(param1:ByteArray) : void
      {
         trace("【receive1V1Result】");
         var _loc5_:int = param1.readByte();
         var _loc2_:int = param1.readByte();
         var _loc4_:int = param1.readByte();
         var _loc3_:int = param1.readInt();
         CompeteModule.getInstance().receiveResult(_loc5_,_loc2_,_loc4_,_loc3_);
      }
      
      public static function receive1V1Exception(param1:ByteArray) : void
      {
         trace("【receive1V1Exception】");
         var _loc2_:int = param1.readInt();
         CompeteModule.getInstance().receiveException(_loc2_);
      }
      
      public static function receive1V1Offline(param1:ByteArray) : void
      {
         trace("【receive1V1Offline】");
         var _loc2_:int = param1.readInt();
         CompeteModule.getInstance().receiveOffline(_loc2_);
      }
      
      public static function receive1V1Reward(param1:ByteArray) : void
      {
         trace("【receive1V1Reward】");
         CompeteModule.getInstance().receivePrepare();
      }
      
      public static function receiveGetRewardFail(param1:ByteArray) : void
      {
         PromptControl.getInstance().debugText("收到获取奖励失败消息");
         trace("【receiveGetRewardFail】");
      }
      
      public static function receivePlayer1V1Reward(param1:ByteArray) : void
      {
         PromptControl.getInstance().debugText("收到玩家得到1V1奖励的信息");
         trace("【receivePlayer1V1Reward】");
      }
      
      public static function onPKEvaluate(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc11_:int = param1.readInt();
         var _loc19_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc15_:int = param1.readInt();
         var _loc14_:int = param1.readInt();
         var _loc17_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc13_:int = param1.readInt();
         var _loc16_:int = param1.readInt();
         var _loc18_:int = _loc15_ - (_loc14_ + _loc17_ + _loc10_ + _loc7_ + _loc5_);
         if(_loc15_ == 0)
         {
            _loc18_ = 0;
            _loc14_ = 0;
            _loc17_ = 0;
            _loc10_ = 0;
            _loc7_ = 0;
            _loc5_ = 0;
         }
         var _loc6_:int = param1.readInt();
         var _loc12_:int = param1.readInt();
         PKKingControl.getInstance().setPacksId(_loc6_,_loc12_);
         trace("收到玩家PK评价_result:",_loc4_," id:",_loc2_," _expendTime：",_loc8_,"_doubleHit:",_loc11_,"_hitCount:",_loc19_,"_pkEvaluate:",_loc9_,"_pkTotalExp:",_loc15_);
         CompeteModule.getInstance().setType(2);
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "_result":_loc4_,
            " id":_loc2_,
            " _expendTime":_loc8_,
            "_doubleHit":_loc11_,
            "_hitCount":_loc19_,
            "_pkEvaluate":_loc9_,
            "_pkTotalExp":_loc15_,
            "_baseExp":_loc14_,
            " _winExp":_loc17_,
            " _levelExp":_loc10_,
            "_winCountExp":_loc7_,
            "_specialExp":_loc5_,
            "_PKKingInteger":_loc13_,
            "_PKKingDanRewardType":_loc6_,
            "_PKKingDanReward":_loc12_,
            "_PKKingChange":_loc16_
         });
         ReportLogUtils.send(_loc3_,"receivePKEvaluate");
         CompeteModule.getInstance().getPKEvaluate(_loc4_,_loc2_,_loc11_,_loc19_,_loc14_,_loc17_,_loc10_,_loc7_,_loc5_,_loc18_,_loc13_,_loc16_,0);
      }
      
      public static function receivePKLevelUp(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc4_:PlayerData = GameData.g_playerList.getPlayer(_loc2_);
         trace("收到玩家升级信息: _playerId:",_loc2_,"_curExp:",_loc5_," GameData.g_id:",GameData.g_id);
         if(_loc4_)
         {
            _loc4_.competeExp = _loc5_;
            _loc4_.competeLevel = _loc6_;
         }
         else
         {
            PromptControl.getInstance().debugText("收到玩家竞技等级升级协议，但是玩家不存在:" + _loc2_,1);
         }
      }
      
      public static function onOtherLoginPK(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
      }
      
      public static function onReceiveIsPKOpen(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         CompeteModule.getInstance().receivePKState(_loc2_);
      }
      
      public static function onPKDanData(param1:ByteArray) : void
      {
         var _loc7_:int = int(param1.readUnsignedInt());
         var _loc3_:int = int(param1.readUnsignedInt());
         var _loc5_:int = int(param1.readUnsignedInt());
         var _loc2_:int = int(param1.readUnsignedInt());
         var _loc4_:int = int(param1.readUnsignedInt());
         var _loc6_:int = int(param1.readUnsignedInt());
         var _loc8_:int = int(param1.readUnsignedInt());
         PKKingControl.getInstance().setPkkingDanData(_loc7_,_loc3_,_loc5_,_loc4_,_loc6_,_loc8_,_loc2_);
         PKKingEvaluateControl.instance.updatePKKingEvaluatePanel();
      }
      
      public static function onPKDanReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(param1.readUnsignedInt());
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("上赛季没段位,不能领取");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("背包满 ");
         }
         PKKingEvaluateControl.instance.updatePKKingEvaluatePanel();
      }
      
      public static function onPKDanExchangeRes(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("兑换成功");
         }
      }
      
      public static function onPKDanUseProtect(param1:ByteArray) : void
      {
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc2_:PropBaseData = GameData.g_propList.getProp(_loc5_);
         var _loc3_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "Id":_loc2_.name,
            "Num":_loc6_
         });
         ReportLogUtils.send(_loc3_,"onPKDanUseProtect");
         var _loc4_:String = "已自动使用" + _loc2_.name + _loc6_ + "张，使段位不下降！";
         var _loc7_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc4_,"系统提示",3);
         _loc7_.yesLabel = "知道了";
         PromptWindowControl.getInstance().prompt(_loc7_,false);
      }
   }
}

