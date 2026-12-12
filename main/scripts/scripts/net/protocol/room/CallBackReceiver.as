package net.protocol.room
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.HintTextControl;
   import control.KeyControl;
   import control.compete.CompeteModule;
   import control.room.RoomControl;
   import control.room.RoomPlayerItemData;
   import control.ui.ChatControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.DataChatMsg;
   import data.GameData;
   import data.PlayerData;
   import event.PassEvent;
   import flash.utils.ByteArray;
   import func.BeastRace.BeastRaceControl;
   import func.PKRace.PKRaceControl;
   import func.barracks.data.GodCampIconConfigData;
   import func.barracks.data.GodCampIconConfigDataItem;
   import func.barracks.data.GodCampIconOtherData;
   import func.chaosDemo.ChaosDemoControl;
   import func.desperatePass.DesperatePassControl;
   import func.roomInvite.RoomInviteControl;
   import func.roomInvite.RoomInviteOnePlayer;
   import func.unifyTask.UnifyTaskModule;
   import net.Gateway;
   import net.protocol.adventure.Send;
   import newFunc.beastWordMap.BeastWorldControl;
   import newFunc.fairRace.FairRaceControl;
   import newFunc.qiHunPass.QiHunPassControl;
   import newFunc.teamHall.TeamHallControl;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingControl;
   import ui.room.RoomItem;
   import utils.ByteArrayUtilsForRead;
   import utils.ConnectLog;
   
   public class CallBackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.room.CallbackReceiver";
      
      public function CallBackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(28673,onCreatRoom);
         Gateway.register(28675,onGetRoomList);
         Gateway.register(28678,onEnterRoomFail);
         Gateway.register(28679,onEnterRoomSuccess);
         Gateway.register(28677,onOtherEnterRoom);
         Gateway.register(28686,onOtherExitRoom);
         Gateway.register(28685,onExitRoomResult);
         Gateway.register(28688,onKickPlayer);
         Gateway.register(28690,onConvertRoomHead);
         Gateway.register(28692,onChangePlaceSuccess);
         Gateway.register(28693,onPlayerChangePlace);
         Gateway.register(28695,onChangeSite);
         Gateway.register(28681,onChangeReadyState);
         Gateway.register(297,onEnterFightServer);
         Gateway.register(298,onOtherEnterFightServer);
         Gateway.register(299,onRoomFightStart);
         Gateway.register(28697,onWait1V1);
         Gateway.register(28701,on1V1Start);
         Gateway.register(28700,onEnterFS1V1);
         Gateway.register(28703,onCancelMatch);
         Gateway.register(28705,onResourceOk);
         Gateway.register(28721,onStartAdventure);
         Gateway.register(5456,onPrepareLoad);
         Gateway.register(5458,onOtherLoadCompleted);
         Gateway.register(28698,onStart1V1);
         Gateway.register(28723,onPKLoadingFail);
         Gateway.register(28743,onStartSpeedCompete);
         Gateway.register(28753,onReceiveRoomCount);
         Gateway.register(3398,onReceiveRoomInviteList);
         Gateway.register(28756,receiveSwitchRoomResult);
         Gateway.register(5494,onStartHunter);
      }
      
      public static function onCreatRoom(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:String = null;
         var _loc3_:AdventureData = null;
         var _loc6_:int = param1.readByte();
         if(_loc6_ == 0)
         {
            _loc5_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc2_ = param1.readUTF();
            trace("返回创建房间成功的消息！是否成功[",_loc6_,"]sceneID[",_loc5_,"]房间类型[",_loc4_,"]房间名字[",_loc2_,"]");
            RoomControl.getInstance().receiveCreatRoomMsg(_loc5_,_loc4_,_loc2_);
            BeastRaceControl.getInstance().updatePanelData();
            TeamHallControl.getInstance().updateRoomData();
            onEnterTeamChannelMyself();
            if(_loc4_ == 181852)
            {
               DesperatePassControl.getInstance().m_currentMatchState = 0;
               DesperatePassControl.getInstance().update();
            }
            if(_loc4_ == 182342)
            {
               ChaosDemoControl.getInstance().m_currentMatchState = 0;
               ChaosDemoControl.getInstance().update();
            }
            if(QiHunPassControl.getInstance().isQiHunPassId(_loc4_))
            {
               QiHunPassControl.getInstance().m_currentMatchState = 0;
               QiHunPassControl.getInstance().updatePanel();
            }
         }
         else
         {
            switch(_loc6_)
            {
               case 1:
                  PromptControl.getInstance().autoDestroyText("房间类型不存在");
                  break;
               case 3:
                  HintTextControl.getInstance().showMsgById(1606);
                  break;
               case 4:
                  if(RoomControl.getInstance().stateData.panelType == 3)
                  {
                     PromptControl.getInstance().autoDestroyText("当前武魂等级不能在这个频道创建房间！");
                  }
                  else
                  {
                     _loc3_ = AdventureModel.getInstance().getDataById(RoomControl.getInstance().stateData.roomType);
                     if(_loc3_)
                     {
                        if(GameData.me.level > _loc3_.maxLevel)
                        {
                           HintTextControl.getInstance().showMsgByIdArg(1614,[_loc3_.maxLevel]);
                        }
                        else if(GameData.me.level < _loc3_.minLevel)
                        {
                           HintTextControl.getInstance().showMsgByIdArg(1604,[_loc3_.minLevel]);
                        }
                        else
                        {
                           PromptControl.getInstance().autoDestroyText("出战武魂等级不符");
                        }
                     }
                     else
                     {
                        PromptControl.getInstance().autoDestroyText("创建房间失败");
                     }
                  }
                  break;
               case 5:
                  HintTextControl.getInstance().showMsgById(1603);
                  break;
               case 6:
                  PromptControl.getInstance().autoDestroyText("未到关卡开启时间");
                  break;
               case 7:
                  PromptControl.getInstance().autoDestroyText("出战武魂等级不符合");
                  break;
               case 8:
                  PromptControl.getInstance().autoDestroyText("创建房间异常，稍后再试");
                  break;
               case 12:
                  PromptControl.getInstance().autoDestroyText("已经超过每天可以进入的次数");
                  break;
               case 13:
                  PromptControl.getInstance().autoDestroyText("兵贵神速尚未开放");
                  break;
               case 14:
                  PromptControl.getInstance().autoDestroyText("今天掉线太多了，请明天再来");
                  break;
               case 15:
                  PromptControl.getInstance().autoDestroyText("名字违规请修改名字");
                  break;
               case 17:
                  PromptControl.getInstance().autoDestroyText("当前场景无法前往该副本");
                  break;
               case 18:
                  PromptControl.getInstance().autoDestroyText("出战武魂已过期");
                  break;
               case 19:
                  PromptControl.getInstance().autoDestroyText("100级优+武魂数量不足");
                  break;
               case 31:
                  PromptControl.getInstance().autoDestroyText("出战阵容武魂不够3个");
                  break;
               case 32:
                  PromptControl.getInstance().autoDestroyText("设置了相同的武魂出战阵容");
                  break;
               case 41:
                  PromptControl.getInstance().autoDestroyText("创建房间失败");
                  break;
               case 42:
                  PromptControl.getInstance().autoDestroyText("出战武魂不足");
                  break;
               case 43:
                  PromptControl.getInstance().autoDestroyText("出战相同武魂");
                  break;
               case 44:
                  PromptControl.getInstance().autoDestroyText("存在禁武魂");
            }
            RoomControl.getInstance().receiveCreatRoomFail();
         }
      }
      
      public static function onGetRoomList(param1:ByteArray) : void
      {
         var _loc15_:int = 0;
         var _loc16_:Boolean = false;
         var _loc14_:int = 0;
         var _loc5_:String = null;
         var _loc17_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:int = 0;
         var _loc13_:String = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:RoomItem = null;
         var _loc6_:int = 0;
         trace("收到房间列表消息！！");
         var _loc4_:int = param1.readInt();
         var _loc12_:int = param1.readInt();
         var _loc9_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc12_)
         {
            _loc15_ = param1.readInt();
            _loc14_ = param1.readByte();
            if(_loc14_ == 1)
            {
               _loc16_ = true;
            }
            else
            {
               _loc16_ = false;
            }
            _loc10_ = param1.readByte();
            _loc5_ = param1.readUTF();
            _loc17_ = param1.readInt();
            _loc11_ = param1.readByte();
            _loc2_ = param1.readByte();
            _loc13_ = param1.readUTF();
            _loc8_ = param1.readByte();
            _loc7_ = param1.readByte();
            _loc3_ = new RoomItem(_loc4_,_loc5_,_loc16_,_loc11_,_loc2_,_loc10_,_loc15_,_loc13_,_loc17_,_loc7_,_loc8_);
            _loc9_.push(_loc3_);
            _loc6_++;
         }
         _loc9_.sort(sortByWeight);
         RoomControl.getInstance().receiveRoomList(_loc4_,_loc9_);
         trace("收到房间列表类型：[",_loc4_,"]数量[",_loc12_,"]");
      }
      
      public static function sortByWeight(param1:RoomItem, param2:RoomItem) : int
      {
         if(param1.showWeight < param2.showWeight)
         {
            return 1;
         }
         if(param1.showWeight == param2.showWeight)
         {
            return 0;
         }
         return -1;
      }
      
      public static function onEnterRoomFail(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         var _loc3_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               trace("房间不存在");
               break;
            case 1:
               trace("房间人数已满");
               break;
            case 2:
               trace("密码错误");
               break;
            case 3:
               trace("活力值不够");
               break;
            case 4:
               trace("等级不够");
               break;
            case 5:
               trace("未完成前提条件");
         }
         RoomControl.getInstance().receiveEnterRoomFail(_loc2_,_loc3_);
      }
      
      public static function onEnterRoomSuccess(param1:ByteArray) : void
      {
         var _loc16_:int = 0;
         var _loc34_:String = null;
         var _loc24_:int = 0;
         var _loc12_:int = 0;
         var _loc9_:int = 0;
         var _loc32_:int = 0;
         var _loc31_:int = 0;
         var _loc6_:int = 0;
         var _loc36_:int = 0;
         var _loc17_:int = 0;
         var _loc14_:int = 0;
         var _loc41_:int = 0;
         var _loc2_:int = 0;
         var _loc40_:int = 0;
         var _loc42_:int = 0;
         var _loc10_:int = 0;
         var _loc23_:int = 0;
         var _loc19_:int = 0;
         var _loc38_:int = 0;
         var _loc18_:int = 0;
         var _loc20_:int = 0;
         var _loc7_:int = 0;
         var _loc35_:int = 0;
         var _loc4_:GodCampIconOtherData = null;
         var _loc21_:int = 0;
         var _loc37_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:int = 0;
         var _loc44_:int = 0;
         var _loc15_:PlayerData = null;
         var _loc39_:int = 0;
         var _loc43_:int = param1.readInt();
         var _loc28_:int = param1.readInt();
         var _loc29_:int = param1.readInt();
         var _loc3_:String = param1.readUTF();
         var _loc13_:int = param1.readByte();
         var _loc25_:int = param1.readByte();
         var _loc22_:int = param1.readByte();
         var _loc27_:int = param1.readByte();
         PromptControl.getInstance().debugText("siteType为" + _loc27_,1);
         var _loc33_:int = param1.readInt();
         trace("收到加入房间成功协议！sn[",_loc43_,"]type[",_loc29_,"]name[",_loc3_,"]seatId[",_loc22_,"]_num[",_loc33_,"]seatNum[",_loc25_,"]sceneId[",_loc28_,"]");
         RoomControl.getInstance().receiveEnterRoom(_loc43_,_loc29_,_loc3_,_loc22_,_loc28_,_loc27_);
         var _loc30_:int = 0;
         _loc30_ = 0;
         while(_loc30_ < _loc33_)
         {
            _loc16_ = param1.readInt();
            _loc34_ = param1.readUTF();
            _loc24_ = param1.readInt();
            _loc12_ = param1.readInt();
            _loc9_ = param1.readByte();
            _loc32_ = param1.readInt();
            _loc31_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc36_ = param1.readInt();
            _loc17_ = param1.readInt();
            _loc14_ = param1.readInt();
            _loc41_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc40_ = param1.readInt();
            _loc42_ = param1.readInt();
            _loc10_ = param1.readInt();
            _loc23_ = param1.readInt();
            _loc19_ = param1.readInt();
            _loc38_ = param1.readInt();
            _loc18_ = param1.readInt();
            _loc20_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc35_ = param1.readInt();
            _loc4_ = new GodCampIconOtherData(param1);
            _loc21_ = param1.readByte();
            _loc37_ = param1.readByte();
            _loc8_ = param1.readByte();
            _loc11_ = param1.readInt();
            _loc44_ = param1.readInt();
            _loc15_ = new PlayerData();
            _loc15_.siteType = _loc37_;
            _loc15_.id = _loc16_;
            _loc15_.name = _loc34_;
            _loc15_.isReturn = _loc24_;
            _loc15_.isNew = _loc12_;
            _loc15_.sex = _loc9_;
            _loc15_.updateAttr(21,_loc32_);
            _loc15_.updateAttr(22,_loc31_);
            _loc15_.updateAttr(23,_loc6_);
            _loc15_.updateAttr(24,_loc36_);
            _loc15_.updateAttr(40,_loc17_);
            _loc15_.updateAttr(89,_loc38_);
            _loc15_.updateAttr(234,_loc7_);
            _loc15_.updateAttr(236,_loc35_);
            _loc15_.vipLevel = _loc23_;
            _loc15_.vipStatus = _loc19_;
            _loc15_.soulID = _loc10_;
            _loc15_.level = _loc42_;
            _loc15_.credit = _loc11_;
            _loc15_.advRewardCount = _loc44_;
            updatePlayerGodCampIcon(_loc15_,_loc4_);
            _loc15_.updateAttr(41,_loc14_);
            _loc15_.updateAttr(42,_loc41_);
            _loc15_.updateAttr(43,_loc2_);
            _loc15_.updateAttr(44,_loc40_);
            _loc15_.updateAttr(225,_loc18_);
            _loc15_.updateAttr(230,_loc20_);
            addTeamerEnterChat(_loc15_);
            trace("添加房间人员信息:name[",_loc15_.name,"]id[",_loc15_.id,"]index[",_loc21_,"]state[",_loc8_,"]");
            RoomControl.getInstance().receiveMovePlayer(_loc15_,_loc21_,_loc8_,_loc37_);
            _loc30_++;
         }
         var _loc26_:int = param1.readInt();
         _loc30_ = 1;
         while(_loc30_ <= _loc26_)
         {
            _loc39_ = param1.readByte();
            RoomControl.getInstance().receiveChangeSite(_loc30_,_loc39_);
            _loc30_++;
         }
         var _loc5_:int = param1.readInt();
         _loc30_ = 1;
         while(_loc30_ <= _loc5_)
         {
            _loc39_ = param1.readByte();
            _loc30_++;
         }
         TeamHallControl.getInstance().selectedPassId = _loc29_;
         TeamHallControl.getInstance().updateRoomData();
         if(_loc29_ == 181852)
         {
            DesperatePassControl.getInstance().update();
            DesperatePassControl.getInstance().openPanel();
         }
         if(_loc29_ == 182342)
         {
            ChaosDemoControl.getInstance().update();
            ChaosDemoControl.getInstance().openPanel();
         }
         if(QiHunPassControl.getInstance().isQiHunPassId(_loc29_))
         {
            QiHunPassControl.getInstance().updatePanel();
            QiHunPassControl.getInstance().openPanel();
            QiHunPassControl.getInstance().closeFindPanel();
         }
         onEnterTeamChannelMyself();
      }
      
      private static function onEnterTeamChannelMyself() : void
      {
         var _loc1_:DataChatMsg = new DataChatMsg();
         _loc1_.channelId = 4;
         _loc1_.showName = false;
         _loc1_.msgStr = "你进入了组队频道!";
         ChatControl.getInstance().addChatMsg(_loc1_);
      }
      
      private static function updatePlayerGodCampIcon(param1:PlayerData, param2:GodCampIconOtherData) : void
      {
         var _loc3_:int = 0;
         var _loc4_:GodCampIconConfigDataItem = null;
         param1.godCampId = param2.godCampId;
         param1.godCampLv = param2.godCampLv;
         param1.godCampMemberType = param2.godCampMemberType;
         param1.godCampName = param2.godCampName;
         param1.currentIcon = [];
         _loc3_ = 0;
         while(_loc3_ < param2.currentIcon.length)
         {
            _loc4_ = GodCampIconConfigData.getInstance().getItem(param2.currentIcon[_loc3_]);
            if(_loc4_)
            {
               param1.currentIcon[_loc3_] = _loc4_.res;
            }
            else
            {
               param1.currentIcon[_loc3_] = "";
            }
            _loc3_++;
         }
      }
      
      public static function onOtherEnterRoom(param1:ByteArray) : void
      {
         var _loc12_:int = param1.readInt();
         var _loc23_:String = param1.readUTF();
         var _loc19_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc7_:int = param1.readByte();
         var _loc22_:int = param1.readInt();
         var _loc21_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc25_:int = param1.readInt();
         var _loc13_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         var _loc28_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc27_:int = param1.readInt();
         var _loc29_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc18_:int = param1.readInt();
         var _loc15_:int = param1.readInt();
         var _loc26_:int = param1.readInt();
         var _loc14_:int = param1.readInt();
         var _loc16_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc24_:int = param1.readInt();
         var _loc3_:GodCampIconOtherData = new GodCampIconOtherData(param1);
         var _loc17_:int = param1.readByte();
         var _loc20_:int = param1.readByte();
         var _loc6_:int = param1.readByte();
         var _loc11_:PlayerData = new PlayerData();
         _loc11_.id = _loc12_;
         _loc11_.name = _loc23_;
         _loc11_.sex = _loc7_;
         _loc11_.isReturn = _loc19_;
         _loc11_.isNew = _loc9_;
         _loc11_.credit = param1.readInt();
         _loc11_.advRewardCount = param1.readInt();
         updatePlayerGodCampIcon(_loc11_,_loc3_);
         _loc11_.updateAttr(21,_loc22_);
         _loc11_.updateAttr(22,_loc21_);
         _loc11_.updateAttr(23,_loc4_);
         _loc11_.updateAttr(24,_loc25_);
         _loc11_.updateAttr(40,_loc13_);
         _loc11_.updateAttr(89,_loc26_);
         _loc11_.updateAttr(41,_loc10_);
         _loc11_.updateAttr(42,_loc28_);
         _loc11_.updateAttr(43,_loc2_);
         _loc11_.updateAttr(44,_loc27_);
         _loc11_.updateAttr(225,_loc14_);
         _loc11_.updateAttr(230,_loc16_);
         _loc11_.updateAttr(234,_loc5_);
         _loc11_.updateAttr(236,_loc24_);
         _loc11_.vipLevel = _loc18_;
         _loc11_.vipStatus = _loc15_;
         _loc11_.soulID = _loc8_;
         _loc11_.level = _loc29_;
         _loc11_.siteType = _loc20_;
         trace("添加房间人员信息:name[",_loc11_.name,"]id[",_loc11_.id,"]index[",_loc17_,"]state[",_loc6_,"]");
         if(_loc20_ == 1)
         {
            PromptControl.getInstance().debugText("进入旁观");
         }
         if(_loc11_.id != GameData.g_id && _loc11_.siteType == 1)
         {
            PromptControl.getInstance().autoDestroyText("又来了一个看热闹的");
         }
         addTeamerEnterChat(_loc11_);
         RoomControl.getInstance().receiveMovePlayer(_loc11_,_loc17_,_loc6_,_loc20_);
         TeamHallControl.getInstance().updateRoomData();
         DesperatePassControl.getInstance().update();
         ChaosDemoControl.getInstance().update();
         QiHunPassControl.getInstance().updatePanel();
      }
      
      private static function addTeamerEnterChat(param1:PlayerData) : void
      {
         var _loc2_:DataChatMsg = null;
         if(param1.id != GameData.me.id)
         {
            _loc2_ = new DataChatMsg();
            _loc2_.playerID = param1.id;
            _loc2_.playerName = param1.name;
            _loc2_.channelId = 4;
            _loc2_.msgStr = "进入了组队频道!";
            ChatControl.getInstance().addChatMsg(_loc2_);
         }
      }
      
      public static function onOtherExitRoom(param1:ByteArray) : void
      {
         var _loc4_:DataChatMsg = null;
         var _loc2_:int = param1.readInt();
         KeyControl.tage = false;
         trace("房间中玩家离开:playerId[",_loc2_,"]");
         var _loc3_:RoomPlayerItemData = RoomControl.getInstance().stateData.getRoomPlayerById(_loc2_);
         RoomControl.getInstance().receiveRemovePlayer(_loc2_);
         TeamHallControl.getInstance().updateRoomData();
         DesperatePassControl.getInstance().update();
         ChaosDemoControl.getInstance().update();
         QiHunPassControl.getInstance().updatePanel();
         _loc4_ = new DataChatMsg();
         _loc4_.playerID = _loc2_;
         if(_loc3_)
         {
            _loc4_.playerName = _loc3_.playerData.name;
         }
         _loc4_.channelId = 4;
         _loc4_.msgStr = "离开了组队频道!";
         ChatControl.getInstance().addChatMsg(_loc4_);
      }
      
      public static function onExitRoomResult(param1:ByteArray) : void
      {
         var _loc3_:DataChatMsg = null;
         var _loc2_:int = param1.readByte();
         if(_loc2_ == 1)
         {
            trace("离开房间失败......");
            RoomControl.getInstance().receiveLeaveRoom();
         }
         else
         {
            trace("离开房间成功");
            RoomControl.getInstance().createRoomTime = 0;
            RoomControl.getInstance().receiveLeaveRoom();
            TeamHallControl.getInstance().updateRoomData();
            BeastWorldControl.getInstance().updateBeastWorldPanel();
            DesperatePassControl.getInstance().update();
            ChaosDemoControl.getInstance().update();
            QiHunPassControl.getInstance().updatePanel();
            _loc3_ = new DataChatMsg();
            _loc3_.channelId = 4;
            _loc3_.showName = false;
            _loc3_.msgStr = "你离开了组队频道!";
            ChatControl.getInstance().addChatMsg(_loc3_);
            if(RoomControl.getInstance().stateData.roomType == 181852)
            {
               DesperatePassControl.getInstance().openPanel();
            }
            if(RoomControl.getInstance().stateData.roomType == 182342)
            {
               ChaosDemoControl.getInstance().openPanel();
            }
            if(QiHunPassControl.getInstance().isQiHunPassId(RoomControl.getInstance().stateData.roomType))
            {
               QiHunPassControl.getInstance().openPanel();
            }
            if(staticCFG.isPKInviteCompete)
            {
               staticCFG.isPKInviteCompete = false;
            }
         }
         if(UnifyTaskModule.getInstance().index >= 0)
         {
            UnifyTaskModule.getInstance().index = -1;
            net.protocol.adventure.Send.getAdventureList();
         }
      }
      
      public static function onKickPlayer(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         if(_loc2_ == GameData.g_id)
         {
            RoomControl.getInstance().receiveKickMyself();
         }
         else
         {
            RoomControl.getInstance().receiveRemovePlayer(_loc2_);
         }
         trace("获取踢出玩家协议playerId[",_loc2_,"]");
      }
      
      public static function onConvertRoomHead(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         RoomControl.getInstance().receiveRoomChangeOwner(_loc2_);
         trace("收到改变房主协议[",_loc2_,"]");
      }
      
      public static function onChangePlaceSuccess(param1:ByteArray) : void
      {
         var _loc3_:String = null;
         var _loc2_:int = param1.readByte();
         trace("收到自己移动成功的协议[",_loc2_,"]");
         if(_loc2_ != 0)
         {
            switch(_loc2_ - 1)
            {
               case 0:
                  PromptControl.getInstance().debugText("目标位置不存在或已经有人");
                  break;
               case 1:
                  PromptControl.getInstance().debugText("位置被关闭");
                  break;
               case 2:
                  PromptControl.getInstance().debugText("siteType错误");
                  break;
               case 3:
                  PromptControl.getInstance().debugText("参战人数太少");
                  break;
               case 4:
                  PromptControl.getInstance().debugText("准备状态下不可以切换位置");
                  break;
               default:
                  PromptControl.getInstance().debugText("不知道啥原因反正是失败了");
            }
            if(_loc2_ == 1)
            {
               _loc3_ = "目标位置有人";
            }
            else
            {
               _loc3_ = "位置已经关闭";
            }
            trace("自己移动失败，原因是:" + _loc3_);
         }
      }
      
      public static function onPlayerChangePlace(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readByte();
         var _loc4_:int = param1.readByte();
         RoomControl.getInstance().receiveMovePlayerById_new(_loc2_,_loc3_,_loc4_);
         trace("收到玩家移动的协议[",_loc2_,"]place[",_loc3_,"]");
      }
      
      public static function onChangeSite(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         var _loc3_:int = param1.readByte();
         RoomControl.getInstance().receiveChangeSite(_loc2_,_loc3_);
         trace("收到改变座位状态的协议[",_loc2_,"]state[",_loc3_,"]");
         TeamHallControl.getInstance().updateRoomData();
         DesperatePassControl.getInstance().update();
         ChaosDemoControl.getInstance().update();
         QiHunPassControl.getInstance().updatePanel();
      }
      
      public static function onChangeReadyState(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readByte();
         RoomControl.getInstance().receiveChangePlayerState(_loc2_,_loc3_);
         TeamHallControl.getInstance().updateRoomData();
         DesperatePassControl.getInstance().update();
         ChaosDemoControl.getInstance().update();
         QiHunPassControl.getInstance().updatePanel();
         trace("收到改变玩家准备状态协议[",_loc2_,"]ready[",_loc3_,"]");
      }
      
      public static function onEnterFightServer(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         trace("收到服务器给的从房间正式进入战斗服务器的协议");
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         RoomControl.getInstance().receiveSceneInfo(_loc2_,_loc3_,_loc4_);
         var _loc6_:int = param1.readByte();
         _loc5_ = 0;
         while(_loc5_ < _loc6_)
         {
            _loc7_ = param1.readInt();
            RoomControl.getInstance().receivePlayerLinkComplete(_loc7_);
            _loc5_++;
         }
      }
      
      public static function onOtherEnterFightServer(param1:ByteArray) : void
      {
         trace("收到其他人正式进入战斗服务器成功");
         var _loc2_:int = param1.readInt();
         RoomControl.getInstance().receivePlayerLinkComplete(_loc2_);
      }
      
      public static function onRoomFightStart(param1:ByteArray) : void
      {
         trace("收到游戏正式开始");
         RoomControl.getInstance().receiveGameStart();
      }
      
      public static function onWait1V1(param1:ByteArray) : void
      {
         trace("收到开始匹配的消息");
         RoomControl.getInstance().receiveStartMatch();
      }
      
      public static function onCancelMatch(param1:ByteArray) : void
      {
         trace("收到取消匹配的消息");
         RoomControl.getInstance().receiveCancelMatch();
      }
      
      public static function on1V1Start(param1:ByteArray) : void
      {
         trace("收到1V1战斗开始的消息");
         RoomControl.getInstance().receiveGameStart();
      }
      
      public static function onEnterFS1V1(param1:ByteArray) : void
      {
         trace("收到进入1V1场景的消息");
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         RoomControl.getInstance().receiveSceneInfo(_loc2_,_loc3_,_loc4_);
      }
      
      public static function onResourceOk(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         PromptControl.getInstance().debugText("收到1V1中玩家资源加载完毕的消息, playerId[" + _loc2_ + "]");
         CompeteModule.getInstance().receivePlayerLoadingComplete(_loc2_);
      }
      
      public static function onStartAdventure(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         ConnectLog.getInstance().writeLog("onStartAdventure result = " + _loc2_);
         RoomControl.getInstance().receiveStartAdventure(_loc2_);
      }
      
      public static function onPrepareLoad(param1:ByteArray) : void
      {
         Global.g_LocalEvents.dispatchEvent(new PassEvent("Pass_Loading_Prepare"));
      }
      
      public static function onOtherLoadCompleted(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         ConnectLog.getInstance().writeLog("onOtherLoadCompleted  result = " + _loc2_);
         if(_loc2_ == 0)
         {
            Global.g_LocalEvents.dispatchEvent(new PassEvent("Pass_Loading_AllCompleted"));
         }
         else
         {
            Global.g_LocalEvents.dispatchEvent(new PassEvent("Pass_Loading_Failure"));
         }
      }
      
      public static function onStart1V1(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         if(RoomControl.getInstance().checkInWheelRoom())
         {
            trace("三军房间");
            PKRaceControl.getInstance().matchSuccess();
         }
         else if(RoomControl.getInstance().checkInRoomType(52))
         {
            BeastRaceControl.getInstance().matchSuccess();
         }
         else if(RoomControl.getInstance().checkInRoomType(53))
         {
            FairRaceControl.getInstance().matchSuccess();
         }
         switch(_loc2_.toString())
         {
            case "1":
               PromptControl.getInstance().debugText("进入1V1PK失败");
               RoomControl.getInstance().receiveCancelMatch();
               return;
            case "-2":
               PromptControl.getInstance().autoDestroyText("武魂等级不对");
               return;
            case "-3":
               PromptControl.getInstance().autoDestroyText("当前分组不能使用该武魂");
               return;
            case "-1":
               PromptControl.getInstance().autoDestroyText("决斗王PK出现异常，请重新进入该界面");
               return;
            case "-4":
               PromptControl.getInstance().autoDestroyText("匹配失败");
               return;
            default:
               if(RoomControl.getInstance().isRoomOwner == false && RoomControl.getInstance().stateData.isAudience == false)
               {
                  RoomControl.getInstance().requestChangeReadyState(0);
               }
               var _loc4_:int = param1.readInt();
               var _loc5_:int = param1.readInt();
               var _loc3_:int = param1.readInt();
               PKKingControl.getInstance().setDanData(_loc5_,_loc3_);
               RoomControl.getInstance().receiveCompeteMatchSuccess(null);
               return;
         }
      }
      
      public static function onPKLoadingFail(param1:ByteArray) : void
      {
         RoomControl.getInstance().receiveCompeteLoadingFail();
      }
      
      public static function onStartSpeedCompete(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         RoomControl.getInstance().receiveStartSpeedCompete(_loc2_);
      }
      
      public static function onReceiveRoomCount(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = param1.readInt();
         var _loc6_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < _loc5_)
         {
            _loc4_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc6_[_loc4_] = _loc2_;
            _loc3_++;
         }
      }
      
      public static function onReceiveRoomInviteList(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:String = null;
         var _loc10_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:int = param1.readInt();
         var _loc11_:Vector.<RoomInviteOnePlayer> = new Vector.<RoomInviteOnePlayer>();
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc7_ = int(param1.readUnsignedInt());
            _loc8_ = int(param1.readUnsignedByte());
            _loc3_ = int(param1.readUnsignedByte());
            _loc9_ = int(param1.readUnsignedByte());
            _loc4_ = param1.readUTF();
            _loc10_ = int(param1.readUnsignedInt());
            _loc5_ = int(param1.readUnsignedByte());
            if(_loc7_ != GameData.g_id)
            {
               _loc11_.push(new RoomInviteOnePlayer(_loc7_,_loc4_,_loc8_,_loc3_,_loc9_,_loc10_,_loc5_));
            }
            _loc6_++;
         }
         RoomInviteControl.getInstance().receivePlayerVec(_loc11_);
      }
      
      public static function receiveSwitchRoomResult(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               RoomControl.getInstance().switchRoomType(_loc3_);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("换频道超时");
               PKKingControl.getInstance().refresh();
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("房间不存在");
               PKKingControl.getInstance().refresh();
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("房间类型相同，无需更换");
               PKKingControl.getInstance().refresh();
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("武魂等级不符合，不能切换房间");
               PKKingControl.getInstance().refresh();
         }
         PKKingControl.getInstance().afterSwitch(_loc2_,_loc3_);
      }
      
      private static function onStartHunter(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readByte(param1));
         RoomControl.getInstance().receiveStartHunter(_loc2_);
      }
   }
}

