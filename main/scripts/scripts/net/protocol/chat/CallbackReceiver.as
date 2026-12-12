package net.protocol.chat
{
   import cfg.Global;
   import cfg.staticCFG;
   import control.BannedControl;
   import control.SceneTalkControl;
   import control.prompt.PromptWindowControl;
   import control.room.RoomControl;
   import control.ui.ChatControl;
   import control.ui.ChatMessageControl;
   import control.ui.SocialControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.DataChatMsg;
   import data.GameData;
   import data.RoleData;
   import data.ServerList;
   import data.TimeData;
   import data.friendData.FriendRoleData;
   import data.friendData.ReceiveChatMsgData;
   import data.passData.PassData;
   import data.propData.PropBaseData;
   import event.FriendListEvent;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import func.barracks.data.BarracksDataControl;
   import func.barracks.invite.BarracksInviteModule;
   import func.delayMsg.DelayMsgControl;
   import func.gradualOpen.GradualOpenModule;
   import func.roomInvite.RoomInviteControl;
   import net.Gateway;
   import net.protocol.logon.Send;
   import newFunc.musicSetting.MusicSettingControl;
   import ui.activity.PromptMsgCanCallBack;
   import ui.adventure.AdventureMapContorl;
   import ui.chat.ChatCfg;
   import ui.chat.output.ChatDelayControl;
   import ui.log.LogManager;
   import ui.prompt.PromptControl;
   import ui.shortcut.ShortcutControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.HashMap;
   import utils.ReportLogUtils;
   import utils.StringUtil;
   
   public class CallbackReceiver
   {
      
      private static var fromPlayerId:int;
      
      private static var m_checkFriendDic:Dictionary = new Dictionary();
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(2310,recvChannalMsg);
         Gateway.register(2311,recvChatErr);
         Gateway.register(513,recvText);
         Gateway.register(534,recvText2);
         Gateway.register(3357,recvSearchFriend);
         Gateway.register(3333,recvAddFriendResp);
         Gateway.register(3342,recvAddBlacklistResp);
         Gateway.register(3343,recvAddEnemy);
         Gateway.register(3344,handleAddRecent);
         Gateway.register(3332,handleGotAddFriendReq);
         Gateway.register(3329,recvFriendList);
         Gateway.register(3330,recvOnlineFriendList);
         Gateway.register(2306,handleGotPrivateChat);
         Gateway.register(2308,handleGotPrivateMsg);
         Gateway.register(2314,onLinkChatServerSuccess);
         Gateway.register(3336,handleDeleteRelationship);
         Gateway.register(3358,returnFriendOnline);
         Gateway.register(3359,returnFriendOffline);
         Gateway.register(3360,returnFriendVipChange);
         Gateway.register(3367,returnFriendTorChange);
         Gateway.register(2316,receiveTextItems);
         Gateway.register(3393,receiveInviteInRoom);
         Gateway.register(3395,receiveInviteResult);
         Gateway.register(2333,receiveInviteInfo);
         Gateway.register(2332,receiveBannedInfo);
         Gateway.register(3403,receiveBadNameInfo);
         Gateway.register(9116,receiveUpdateFriendIntimacy);
         Gateway.register(9129,receiveUpdateFriendRelationLvl);
      }
      
      private static function receiveUpdateFriendIntimacy(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = param1.readUTF();
         var _loc4_:int = param1.readInt();
         var _loc5_:FriendRoleData = GameData.g_friendList.getValue(_loc3_);
         if(_loc5_)
         {
            _loc5_.intimacy = _loc4_;
            if(Global.g_LocalEvents.hasEventListener("friend_list_update"))
            {
               Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_list_update"));
            }
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "friendId":_loc5_.id,
               "friendName":_loc5_.name,
               "intimacy":_loc4_
            });
            ReportLogUtils.send(_loc2_,"friendIntimacy");
         }
      }
      
      private static function receiveUpdateFriendRelationLvl(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:String = param1.readUTF();
         var _loc6_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc7_:FriendRoleData = GameData.g_friendList.getValue(_loc4_);
         if(_loc7_)
         {
            _loc7_.relationLv = _loc6_;
            _loc7_.relation = _loc3_;
            _loc7_.masterOrApprentice = _loc5_ % 10;
            _loc7_.isNotGraduation = Math.floor(_loc5_ / 10);
            SocialControl.getInstance().updateRelationRewardRed();
            if(Global.g_LocalEvents.hasEventListener("friend_list_update"))
            {
               Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_list_update"));
            }
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "friendId":_loc7_.id,
               "friendName":_loc7_.name,
               "relation":_loc3_,
               "relationLvl":_loc6_
            });
            ReportLogUtils.send(_loc2_,"friendRelation");
         }
      }
      
      private static function receiveBannedInfo(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc2_:String = ByteArrayUtilsForRead.readUTF(param1);
         BannedControl.getInstance().receiveBannedInfo(_loc3_ == 1,_loc2_);
      }
      
      private static function recvText2(param1:ByteArray) : void
      {
         var _loc2_:String = param1.readUTF();
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("RECIVE_TEXT_MSG",_loc2_));
      }
      
      private static function recvText(param1:ByteArray) : void
      {
         var _loc2_:DataChatMsg = null;
         _loc2_ = new DataChatMsg();
         _loc2_.channelId = 5;
         _loc2_.msgStr = param1.readUTF();
         ChatControl.getInstance().addChatMsg(_loc2_);
      }
      
      private static function recvSearchFriend(param1:ByteArray) : void
      {
         var _loc3_:FriendRoleData = null;
         var _loc2_:int = param1.readByte();
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("您已提交好友添加申请");
            _loc3_ = new FriendRoleData();
            _loc3_.id = param1.readInt();
            _loc3_.name = ByteArrayUtils.readString(param1);
            _loc3_.sex = param1.readByte();
            _loc3_.level = param1.readInt();
            SocialControl.getInstance().updatePlayerList(_loc3_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("玩家不存在或不在线");
         }
      }
      
      private static function recvAddFriendResp(param1:ByteArray) : void
      {
         var _loc12_:int = 0;
         var _loc6_:String = null;
         var _loc10_:String = null;
         var _loc9_:PromptMsgCanCallBack = null;
         var _loc2_:Boolean = false;
         var _loc4_:FriendRoleData = null;
         var _loc11_:Boolean = false;
         var _loc7_:int = 0;
         var _loc8_:Boolean = false;
         var _loc5_:Array = null;
         var _loc3_:int = param1.readInt();
         switch(_loc3_)
         {
            case 9:
               PromptControl.getInstance().autoDestroyText("已发送申请，请等待");
               break;
            case 12:
            case 51:
               PromptControl.getInstance().autoDestroyText("对方玩家目前不在线啊！");
               break;
            case 11:
               PromptControl.getInstance().autoDestroyText("对方玩家已在你的好友列表里了！");
               break;
            case 19:
               PromptControl.getInstance().autoDestroyText("好友数量已达上限，无法再添加好友");
               break;
            case 1:
               _loc12_ = param1.readInt();
               _loc6_ = ByteArrayUtils.readString(param1);
               _loc10_ = "你已成功添加" + _loc6_ + "为好友";
               if(RoomInviteControl.getInstance().isOpen)
               {
                  _loc10_ += "，现在可以邀请他组队远航啦。";
               }
               _loc9_ = new PromptMsgCanCallBack(_loc10_,"添加好友成功",3,null);
               PromptWindowControl.getInstance().prompt(_loc9_);
               _loc4_ = new FriendRoleData();
               _loc4_.id = _loc12_;
               _loc4_.name = _loc6_;
               _loc4_.sex = param1.readInt();
               _loc4_.VIPLevel = param1.readInt();
               _loc11_ = param1.readBoolean();
               if(_loc11_)
               {
                  _loc7_ = 1;
               }
               else
               {
                  _loc7_ = 0;
               }
               _loc4_.VIPState = _loc7_;
               _loc4_.line = param1.readInt();
               _loc8_ = param1.readBoolean();
               if(_loc8_ == true)
               {
                  _loc4_.online = 1;
                  GameData.g_onlineFriend += 1;
               }
               else
               {
                  _loc4_.online = 0;
               }
               _loc4_.account = param1.readUTF();
               _loc4_.barracksType = param1.readShort();
               _loc5_ = readDscInfo(param1);
               _loc4_.ownTorch = _loc5_[1];
               _loc4_.VIPLevel = _loc5_[2];
               _loc4_.VIPState = _loc5_[3];
               _loc4_.campName = param1.readUTF();
               GameData.g_friendList.put(_loc4_.name,_loc4_);
               ShortcutControl.getInstance().setFriendButtonVisible();
               if(Global.g_LocalEvents.hasEventListener("friend_list_add"))
               {
                  Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_list_add",_loc4_.name));
               }
               if(Global.g_LocalEvents.hasEventListener("friend_online_update"))
               {
                  Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_online_update",_loc4_.name));
               }
               break;
            case 0:
               PromptControl.getInstance().autoDestroyText("对方玩家拒绝加你为好友！");
         }
      }
      
      private static function handleGotAddFriendReq(param1:ByteArray) : void
      {
         var _loc3_:String = null;
         var _loc2_:PromptMsgCanCallBack = null;
         fromPlayerId = param1.readInt();
         var _loc4_:String = ByteArrayUtils.readString(param1);
         if(staticCFG.isHideScene() && MusicSettingControl.getInstance().upWindowMode == 0)
         {
            _loc3_ = "是否确认" + _loc4_ + "加为好友？";
            _loc2_ = new PromptMsgCanCallBack(_loc3_,"系统消息",2,onSure);
            _loc2_.yesLabel = "确定";
            _loc2_.noLabel = "拒绝";
            PromptWindowControl.getInstance().prompt(_loc2_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("有人请求加为好友，可以到好友申请列表中处理");
         }
      }
      
      private static function onSure() : void
      {
         net.protocol.chat.Send.respAddFriend(fromPlayerId,true);
      }
      
      private static function onNo() : void
      {
         net.protocol.chat.Send.respAddFriend(fromPlayerId,false);
      }
      
      private static function handleGotPrivateMsg(param1:ByteArray) : void
      {
         var _loc3_:DataChatMsg = new DataChatMsg();
         _loc3_.playerID = param1.readInt();
         _loc3_.playerName = param1.readUTF();
         _loc3_.destPlayerID = GameData.me.id;
         _loc3_.destPlayerName = GameData.me.name;
         _loc3_.channelId = 6;
         var _loc2_:int = param1.readByte();
         _loc3_.msgStr = param1.readUTF();
         ChatControl.getInstance().addChatMsg(_loc3_);
         LogManager.logTrace("收到密语：",_loc3_.playerName,_loc3_.msgStr);
      }
      
      private static function recvChannalMsg(param1:ByteArray) : void
      {
         var _loc13_:PropBaseData = null;
         var _loc12_:String = null;
         var _loc16_:String = null;
         var _loc14_:RegExp = null;
         var _loc10_:String = null;
         var _loc17_:ReceiveChatMsgData = null;
         var _loc20_:String = null;
         var _loc6_:String = null;
         var _loc4_:RegExp = null;
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc11_:String = null;
         var _loc9_:String = null;
         var _loc18_:String = null;
         var _loc5_:String = null;
         var _loc21_:DataChatMsg = new DataChatMsg();
         _loc21_.channelId = param1.readByte();
         trace("收到channelMsg，channelId为：",_loc21_.channelId,"也就是",ChatCfg.CHANNAL_NAME[_loc21_.channelId]);
         _loc21_.playerID = param1.readInt();
         _loc21_.playerName = param1.readUTF();
         if(_loc21_.playerName == GameData.me.name)
         {
            _loc21_.playerID = GameData.g_id;
         }
         var _loc15_:int = param1.readByte();
         var _loc8_:int = 0;
         while(_loc8_ < _loc15_)
         {
            _loc13_ = ByteArrayUtils.readGoodsInfo(param1);
            if(_loc13_.ItemKind1 == 1 && _loc13_.ItemKind2 == 16)
            {
               _loc13_.treasureItem = ByteArrayUtils.readOtherTreasureItem(param1);
            }
            _loc21_.goodsArr[_loc8_] = _loc13_;
            _loc8_++;
         }
         var _loc7_:int = param1.readByte();
         var _loc19_:int = param1.readByte();
         _loc21_.msgStr = param1.readUTF();
         if(!ChatMessageControl.getInstance().checkFilterChatMessage(_loc21_.playerID))
         {
            _loc12_ = _loc21_.msgStr.valueOf();
            _loc16_ = "color.*\'>";
            _loc14_ = new RegExp(_loc16_,"i");
            _loc10_ = "";
            trace("===>" + _loc12_.match(_loc14_));
            if(_loc12_.match(_loc14_))
            {
               switch(int(_loc21_.channelId))
               {
                  case 0:
                     _loc10_ = _loc12_.replace(_loc14_,"color=\'" + ChatCfg.HCOLOR_WORLD + "\'>");
                     break;
                  case 1:
                     _loc10_ = _loc12_.replace(_loc14_,"color=\'" + ChatCfg.HCOLOR_NEAR + "\'>");
                     break;
                  case 3:
                  case 13:
                     _loc10_ = _loc12_.replace(_loc14_,"color=\'" + ChatCfg.HCOLOR_TEAM + "\'>");
                     break;
                  case 12:
                     _loc10_ = _loc12_.replace(_loc14_,"color=\'" + ChatCfg.HCOLOR_GODCAMP + "\'>");
               }
               if(_loc10_ != "")
               {
                  _loc21_.msgStr = _loc10_;
               }
            }
            if(_loc21_.channelId == 12)
            {
               if(GameData.me.maxSoulLevel < GradualOpenModule.getInstance().getOpenLevel(2))
               {
                  return;
               }
               if(BarracksDataControl.getInstance().cmdData && BarracksDataControl.getInstance().cmdData.playerData)
               {
                  _loc17_ = new ReceiveChatMsgData();
                  _loc17_.roleID = _loc21_.playerID;
                  _loc17_.roleRID = 0;
                  _loc17_.roleCareID = 0;
                  _loc17_.roleName = _loc21_.playerName;
                  _loc17_.message = _loc21_;
                  _loc17_.roleLevel = 0;
                  ChatMessageControl.getInstance().receiverMessage(_loc17_);
                  ChatControl.getInstance().addChatMsg(_loc21_);
               }
               return;
            }
            if(_loc21_.channelId == 8)
            {
            }
            if(_loc21_.channelId == 11)
            {
               _loc21_.shareId = _loc21_.channelId;
               _loc21_.channelId = 9;
            }
            if(_loc21_.channelId == 0)
            {
               _loc20_ = _loc21_.msgStr.valueOf();
               _loc6_ = "help_enduranceRace";
               _loc4_ = new RegExp(_loc6_,"i");
               trace("====" + _loc20_.match(_loc4_));
               if(_loc20_.match(_loc4_))
               {
                  _loc2_ = _loc20_.replace(_loc6_,"");
                  _loc11_ = "<a href=\'event:help_enduranceRace\'>";
                  _loc9_ = "</a>";
                  _loc18_ = "<font color=\'#00FF00\'><u>";
                  _loc5_ = "</font></u>";
                  _loc3_ = _loc2_ + (_loc18_ + _loc11_ + "[前往助力]" + _loc9_ + _loc5_);
                  _loc21_.msgStr = _loc3_;
               }
            }
            ChatControl.getInstance().addChatMsg(_loc21_);
            if(_loc21_.playerID > 0)
            {
               _loc21_.shareId = _loc21_.channelId;
               if(_loc21_.channelId < 4 || _loc21_.channelId == 14)
               {
                  SceneTalkControl.getInstance().addPlayerTalk(_loc21_);
               }
            }
            _loc21_.shareId = 0;
            if(_loc21_.channelId != 0 && _loc21_.channelId != 9 && _loc21_.channelId != 8 && _loc21_.channelId != 14)
            {
               _loc21_.shareId = _loc21_.channelId;
               _loc21_.channelId = 0;
               ChatControl.getInstance().addChatMsg(_loc21_);
            }
         }
         LogManager.logTrace("收到聊天：",_loc21_.channelId,_loc21_.playerName,_loc21_.msgStr);
      }
      
      private static function readChatMsg(param1:ByteArray, param2:int) : void
      {
         var _loc8_:DataChatMsg = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:PropBaseData = null;
         var _loc7_:int = 0;
         var _loc9_:int = param1.readShort();
         var _loc6_:int = 0;
         while(_loc6_ < _loc9_)
         {
            _loc8_ = new DataChatMsg();
            _loc8_.channelId = param2;
            _loc8_.playerID = param1.readInt();
            _loc4_ = param1.readByte();
            _loc8_.playerName = param1.readUTFBytes(_loc4_);
            if(param2 == 6)
            {
               _loc8_.destPlayerID = param1.readInt();
               _loc4_ = param1.readByte();
               _loc8_.destPlayerName = param1.readUTFBytes(_loc4_);
            }
            _loc5_ = param1.readByte();
            _loc7_ = 0;
            while(_loc7_ < _loc5_)
            {
               _loc3_ = ByteArrayUtils.readGoodsInfo(param1);
               _loc8_.goodsArr[_loc3_.itemId + "" + _loc3_.instanceID1 + "" + _loc3_.instanceID2] = _loc3_;
               _loc7_++;
            }
            _loc4_ = param1.readShort();
            _loc8_.msgStr = param1.readUTFBytes(_loc4_);
            if(param2 == 1 || param2 == 0 || param2 == 13)
            {
               ChatDelayControl.getInstance().addDelayMsg(_loc8_);
            }
            else
            {
               ChatControl.getInstance().addChatMsg(_loc8_);
            }
            LogManager.logTrace("收到聊天：",_loc8_.channelId,_loc5_,_loc8_.msgStr);
            if(_loc8_.channelId == 3)
            {
               _loc8_.shareId = _loc8_.channelId;
               _loc8_.channelId = 0;
               ChatControl.getInstance().addChatMsg(_loc8_);
            }
            _loc6_++;
         }
      }
      
      public static function onLinkChatServerSuccess(param1:ByteArray) : void
      {
         LogManager.logTrace(" 聊天注册成功");
         BannedControl.getInstance().requestInfo();
         SocialControl.getInstance().requestAllData();
      }
      
      public static function handleDeleteRelationship(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:String = null;
         var _loc2_:int = int(param1.readUnsignedInt());
         if(_loc2_ == 0)
         {
            _loc4_ = int(param1.readUnsignedInt());
            _loc5_ = int(param1.readUnsignedInt());
            _loc6_ = int(param1.readUnsignedInt());
            _loc3_ = ByteArrayUtils.readString(param1);
            if(_loc4_ == 1)
            {
               if(_loc3_ != "")
               {
                  if(_loc6_ == 1)
                  {
                     GameData.g_onlineFriend -= 1;
                  }
                  GameData.g_friendList.remove(_loc3_);
                  Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_delete",_loc3_));
               }
            }
            else if(_loc4_ == 2)
            {
               if(_loc3_ != "")
               {
                  GameData.g_blackList.remove(_loc3_);
                  Global.g_LocalEvents.dispatchEvent(new FriendListEvent("black_list_update",_loc3_));
               }
            }
         }
      }
      
      public static function recvChatErr(param1:ByteArray) : void
      {
         var _loc2_:int = int(param1.readUnsignedByte());
         ChatControl.getInstance().addErrorMsg(_loc2_);
      }
      
      public static function returnFriendList(param1:ByteArray) : void
      {
         var _loc6_:FriendRoleData = null;
         var _loc4_:int = 0;
         var _loc2_:Boolean = false;
         var _loc5_:int = 0;
         GameData.g_friendList.clear();
         var _loc3_:int = int(param1.readUnsignedShort());
         while(_loc5_ < _loc3_)
         {
            _loc6_ = new FriendRoleData();
            _loc6_.id = param1.readInt();
            _loc6_.rid = param1.readInt();
            _loc4_ = param1.readShort();
            _loc6_.name = param1.readUTFBytes(_loc4_);
            _loc6_.classID = param1.readShort();
            _loc6_.level = param1.readInt();
            _loc6_.friendDegree = param1.readInt();
            LogManager.logTrace("收到好友信息：" + _loc6_.toString());
            GameData.g_friendList.put(_loc6_.name,_loc6_);
            if(GameData.g_enemyList.containsKey(_loc6_.name))
            {
               GameData.g_enemyList.remove(_loc6_.name);
               _loc2_ = true;
            }
            _loc5_++;
         }
         if(Global.g_LocalEvents.hasEventListener("friend_list_update"))
         {
            Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_list_update"));
         }
         if(_loc2_)
         {
            if(Global.g_LocalEvents.hasEventListener("enemy_list_update"))
            {
               Global.g_LocalEvents.dispatchEvent(new FriendListEvent("enemy_list_update"));
            }
         }
      }
      
      public static function sendIsBadName(param1:int, param2:int, param3:int = 0) : void
      {
         net.protocol.logon.Send.sendIsBadName(param1,param2,param3);
      }
      
      private static function checkName(param1:FriendRoleData, param2:HashMap, param3:Array) : void
      {
         var _loc4_:Object = null;
         var _loc5_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc5_ - param1.checkTime > 1209600)
         {
            _loc4_ = {};
            _loc4_.name = param1.name;
            _loc4_.id = param1.id;
            if(!m_checkFriendDic[_loc4_.name])
            {
               param3.push(_loc4_);
               m_checkFriendDic[_loc4_.name] = param1;
            }
         }
         if(param1.checkStatus != 2)
         {
            param2.put(param1.name,param1);
         }
      }
      
      public static function sendFriendRiskName(param1:String, param2:int, param3:HashMap) : void
      {
         if(StringUtil.getMaskWord().IsKeyWord(param1) == 1)
         {
            sendIsBadName(2,1,param2);
            param3.remove(param1);
         }
         else
         {
            sendIsBadName(2,0,param2);
         }
      }
      
      public static function recvFriendList(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         _loc4_ = null;
         _loc5_ = 0;
         _loc4_ = null;
         var _loc6_:int = param1.readByte();
         var _loc7_:FriendRoleData = null;
         var _loc3_:int = 0;
         switch(_loc6_ - 1)
         {
            case 0:
               SocialControl.getInstance().hasGet = true;
               GameData.g_friendList.clear();
               _loc2_ = param1.readInt();
               SocialControl.getInstance().totalFriendCount = _loc2_;
               GameData.g_onlineFriend = 0;
               _loc4_ = [];
               while(_loc3_ < _loc2_)
               {
                  _loc7_ = new FriendRoleData();
                  parseFriendData(_loc7_,param1);
                  LogManager.logTrace("收到好友信息：" + _loc7_.toString());
                  checkName(_loc7_,GameData.g_friendList,_loc4_);
                  _loc3_++;
               }
               if(_loc4_.length > 0)
               {
                  net.protocol.logon.Send.sendCheckRiskName(2,_loc4_,1);
               }
               if(Global.g_LocalEvents.hasEventListener("friend_list_update"))
               {
                  Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_list_update"));
               }
               if(Global.g_LocalEvents.hasEventListener("friend_online_update"))
               {
                  Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_online_update"));
               }
               break;
            case 1:
               GameData.g_blackList.clear();
               _loc8_ = param1.readInt();
               while(_loc3_ < _loc8_)
               {
                  _loc7_ = new FriendRoleData();
                  parseFriendData(_loc7_,param1);
                  LogManager.logTrace("收到黑名单信息：" + _loc7_.toString());
                  GameData.g_blackList.put(_loc7_.name,_loc7_);
                  _loc3_++;
               }
               if(Global.g_LocalEvents.hasEventListener("black_list_update"))
               {
                  Global.g_LocalEvents.dispatchEvent(new FriendListEvent("black_list_update"));
               }
               break;
            case 3:
               GameData.g_recentList.clear();
               _loc5_ = param1.readInt();
               _loc4_ = [];
               while(_loc3_ < _loc5_)
               {
                  _loc7_ = new FriendRoleData();
                  parseFriendData(_loc7_,param1);
                  LogManager.logTrace("收到最近联系人信息：" + _loc7_.toString());
                  checkName(_loc7_,GameData.g_recentList,_loc4_);
                  _loc3_++;
               }
               if(_loc4_.length > 0)
               {
                  net.protocol.logon.Send.sendCheckRiskName(2,_loc4_,2);
               }
               if(Global.g_LocalEvents.hasEventListener("recent_list_update"))
               {
                  Global.g_LocalEvents.dispatchEvent(new FriendListEvent("recent_list_update"));
               }
               break;
            case 15:
               GameData.g_newList.clear();
               _loc5_ = param1.readInt();
               _loc4_ = [];
               while(_loc3_ < _loc5_)
               {
                  _loc7_ = new FriendRoleData();
                  parseFriendData(_loc7_,param1);
                  LogManager.logTrace("收到新增好友信息：" + _loc7_.toString());
                  GameData.g_newList.put(_loc7_.name,_loc7_);
                  checkName(_loc7_,GameData.g_newList,_loc4_);
                  _loc3_++;
               }
               if(_loc4_.length > 0)
               {
                  net.protocol.logon.Send.sendCheckRiskName(2,_loc4_,3);
               }
               if(Global.g_LocalEvents.hasEventListener("new_list_update"))
               {
                  Global.g_LocalEvents.dispatchEvent(new FriendListEvent("new_list_update"));
               }
         }
      }
      
      private static function parseFriendData(param1:FriendRoleData, param2:ByteArray) : void
      {
         param1.id = param2.readInt();
         param1.name = ByteArrayUtils.readString(param2);
         param1.sex = param2.readInt();
         param1.checkStatus = param2.readInt();
         param1.checkTime = param2.readInt();
         param1.relation = param2.readInt();
         param1.intimacy = param2.readInt();
         param1.campName = param2.readUTF();
         param1.notes = param2.readUTF();
         param1.isReturn = param2.readInt();
         param1.relationLv = param2.readInt();
         var _loc3_:int = param2.readInt();
         param1.masterOrApprentice = _loc3_ % 10;
         param1.isNotGraduation = Math.floor(_loc3_ / 10);
         param1.isNew = param2.readInt();
      }
      
      public static function recvOnlineFriendList(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc5_:String = null;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc8_:FriendRoleData = null;
         var _loc4_:int = 0;
         var _loc2_:int = param1.readInt();
         GameData.g_onlineFriend = _loc2_;
         while(_loc4_ < _loc2_)
         {
            _loc7_ = param1.readInt();
            _loc5_ = ByteArrayUtils.readString(param1);
            _loc8_ = GameData.g_friendList.getValue(_loc5_);
            if(!_loc8_)
            {
               _loc8_ = new FriendRoleData();
               _loc8_.id = _loc7_;
               _loc8_.name = _loc5_;
            }
            _loc8_.sex = param1.readInt();
            _loc8_.online = 1;
            _loc8_.VIPLevel = param1.readInt();
            if(param1.readBoolean())
            {
               _loc6_ = 1;
            }
            else
            {
               _loc6_ = 0;
            }
            _loc8_.VIPState = _loc6_;
            _loc8_.line = param1.readInt();
            _loc8_.barracksType = param1.readShort();
            _loc3_ = readDscInfo(param1);
            _loc8_.ownTorch = _loc3_[1];
            _loc8_.VIPLevel = _loc3_[2];
            _loc8_.VIPState = _loc3_[3];
            _loc8_.isReturn = param1.readInt();
            _loc8_.isNew = param1.readInt();
            _loc8_.notes = param1.readUTF();
            LogManager.logTrace("收到好友信息：" + _loc8_.toString());
            GameData.g_friendList.put(_loc8_.name,_loc8_);
            _loc4_++;
         }
         if(Global.g_LocalEvents.hasEventListener("friend_list_update"))
         {
            Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_list_update"));
         }
         if(Global.g_LocalEvents.hasEventListener("friend_online_update"))
         {
            Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_online_update"));
         }
      }
      
      private static function readDscInfo(param1:ByteArray) : Array
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:int = param1.readInt();
         while(_loc3_-- > 0)
         {
            _loc4_ = param1.readInt();
            _loc5_ = param1.readInt();
            switch(_loc4_ - 3)
            {
               case 0:
                  _loc2_[3] = _loc5_ ? 1 : 0;
                  break;
               default:
                  _loc2_[_loc4_] = _loc5_;
            }
         }
         return _loc2_;
      }
      
      public static function returnFriendOnline(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:String = ByteArrayUtils.readString(param1);
         var _loc6_:int = param1.readInt();
         var _loc7_:Boolean = param1.readBoolean();
         if(_loc7_)
         {
            _loc5_ = 1;
         }
         else
         {
            _loc5_ = 0;
         }
         var _loc8_:FriendRoleData = GameData.g_friendList.getValue(_loc3_);
         if(_loc8_)
         {
            if(!GameData.g_friendList.containsKey(_loc3_))
            {
               return;
            }
            DelayMsgControl.getInstance().pushOnlineMsg(_loc3_);
            _loc8_.VIPLevel = _loc6_;
            _loc8_.VIPState = _loc5_;
            _loc4_ = param1.readInt();
            _loc8_.line = _loc4_;
            _loc8_.barracksType = param1.readShort();
            _loc2_ = readDscInfo(param1);
            _loc8_.ownTorch = _loc2_[1];
            _loc8_.isReturn = param1.readInt();
            _loc8_.isNew = param1.readInt();
            _loc8_.notes = param1.readUTF();
            GameData.g_onlineFriend += 1;
            _loc8_.online = 1;
            GameData.g_friendList.remove(_loc3_);
            GameData.g_friendList.put(_loc3_,_loc8_);
            if(Global.g_LocalEvents.hasEventListener("friend_list_update"))
            {
               Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_list_update"));
            }
            if(Global.g_LocalEvents.hasEventListener("friend_online_update"))
            {
               Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_online_update"));
            }
         }
      }
      
      public static function returnFriendOffline(param1:ByteArray) : void
      {
         var _loc2_:String = ByteArrayUtils.readString(param1);
         var _loc3_:FriendRoleData = GameData.g_friendList.getValue(_loc2_);
         if(_loc3_)
         {
            DelayMsgControl.getInstance().pushOfflineMsg(_loc2_);
            _loc3_.online = 0;
            _loc3_.VIPLevel = 0;
            _loc3_.VIPState = 0;
            _loc3_.line = 0;
            GameData.g_friendList.remove(_loc2_);
            GameData.g_friendList.put(_loc2_,_loc3_);
            GameData.g_onlineFriend -= 1;
            if(Global.g_LocalEvents.hasEventListener("friend_list_update"))
            {
               Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_list_update"));
            }
            if(Global.g_LocalEvents.hasEventListener("friend_online_update"))
            {
               Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_online_update"));
            }
         }
      }
      
      public static function returnFriendVipChange(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = ByteArrayUtils.readString(param1);
         var _loc4_:int = param1.readInt();
         var _loc5_:Boolean = param1.readBoolean();
         if(_loc5_)
         {
            _loc3_ = 1;
         }
         else
         {
            _loc3_ = 0;
         }
         var _loc6_:FriendRoleData = GameData.g_friendList.getValue(_loc2_);
         if(_loc6_)
         {
            _loc6_.VIPLevel = _loc4_;
            _loc6_.VIPState = _loc3_;
            _loc6_.online = 1;
            GameData.g_friendList.remove(_loc2_);
            GameData.g_friendList.put(_loc2_,_loc6_);
            if(Global.g_LocalEvents.hasEventListener("friend_list_update"))
            {
               Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_list_update"));
            }
         }
      }
      
      public static function returnFriendTorChange(param1:ByteArray) : void
      {
         var _loc3_:String = ByteArrayUtils.readString(param1);
         var _loc4_:int = param1.readInt();
         var _loc2_:String = ByteArrayUtils.readString(param1);
         var _loc5_:FriendRoleData = GameData.g_friendList.getValue(_loc3_);
         if(_loc5_)
         {
            _loc5_.tor = _loc4_;
            _loc5_.flag = _loc2_;
            _loc5_.online = 1;
            GameData.g_friendList.remove(_loc3_);
            GameData.g_friendList.put(_loc3_,_loc5_);
            if(Global.g_LocalEvents.hasEventListener("friend_list_update"))
            {
               Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_list_update"));
            }
         }
      }
      
      public static function handleGotPrivateChat(param1:ByteArray) : void
      {
         var _loc7_:uint = param1.readUnsignedInt();
         var _loc8_:String = ByteArrayUtils.readString(param1);
         var _loc6_:int = param1.readByte();
         var _loc3_:String = ByteArrayUtils.readString(param1);
         var _loc2_:Date = new Date();
         _loc3_ += "|" + _loc2_.getTime();
         var _loc5_:DataChatMsg = new DataChatMsg();
         _loc5_.msgStr = _loc3_;
         var _loc4_:ReceiveChatMsgData = new ReceiveChatMsgData();
         _loc4_.roleID = _loc7_;
         _loc4_.roleRID = 0;
         _loc4_.roleCareID = 0;
         _loc4_.roleName = _loc8_;
         _loc5_.playerID = _loc7_;
         _loc5_.playerName = _loc8_;
         _loc4_.message = _loc5_;
         _loc4_.roleLevel = 0;
         _loc4_.roleSex = _loc6_;
         ChatMessageControl.getInstance().receiverMessage(_loc4_);
      }
      
      private static function receiveInviteInfo(param1:ByteArray) : void
      {
         var _loc6_:AdventureData = null;
         var _loc15_:String = null;
         var _loc10_:PassData = null;
         var _loc17_:int = param1.readInt();
         var _loc11_:String = param1.readUTF();
         var _loc3_:int = param1.readInt();
         var _loc18_:int = param1.readInt();
         var _loc16_:String = param1.readUTF();
         var _loc12_:TimeData = ByteArrayUtils.readTime(param1);
         var _loc4_:int = int(ByteArrayUtilsForRead.readByte(param1));
         var _loc19_:int = int(ByteArrayUtilsForRead.readByte(param1));
         if(GameData.me.id == _loc17_)
         {
            PromptControl.getInstance().autoDestroyText("邀请组队信息已发送到" + ChatCfg.CHANNAL_NAME[_loc19_] + "频道");
            ChatControl.getInstance().lastInviteTime = DateManage.getInstance().getCheckedNowTime().time / 1000;
         }
         _loc15_ = "";
         var _loc7_:int = RoomControl.getInstance().checkRoomType(_loc3_);
         if(_loc7_ == 8)
         {
            _loc15_ = "邀请你进入<font color=\'#0000ff\'>2V2组队PK</font> ";
         }
         else if(_loc7_ == 9)
         {
            _loc15_ = "邀请你进入<font color=\'#0000ff\'>3V3组队PK</font> ";
         }
         else if(_loc7_ == 10)
         {
            if(_loc4_ == 0)
            {
               _loc15_ = "邀请你<font color=\'#0000ff\'>进行1v1校场切磋</font> ";
            }
            else
            {
               _loc15_ = "邀请你<font color=\'#0000ff\'>旁观</font> ";
            }
         }
         else
         {
            _loc6_ = AdventureModel.getInstance().getDataById(_loc3_);
            if(_loc6_)
            {
               if(_loc6_.groupId >= 112 && _loc6_.groupId <= 114 && AdventureMapContorl.checkIsNewPlayer())
               {
                  return;
               }
               _loc15_ = "邀请你进入" + _loc6_.Level + "级副本<font color=\'#ff9900\'>[" + _loc6_.title + "]</font> ";
            }
            else
            {
               _loc10_ = GameData.g_passKeyBox.getValue(_loc3_);
               _loc15_ = "邀请你进入<font color=\'#0000ff\'>[" + _loc10_.name + "]</font> ";
            }
         }
         trace("收到组队喊话:",_loc17_,"name：",_loc11_,"type",_loc3_,"_roomSn",_loc18_,"_passWord",_loc16_);
         var _loc2_:Date = new Date(_loc12_.year,_loc12_.month - 1,_loc12_.day,_loc12_.hour,_loc12_.minute,_loc12_.second);
         var _loc9_:String = "<a href=\'event:team_invite," + _loc3_ + "," + _loc18_.toString() + "," + _loc16_ + "," + _loc4_ + "\'>";
         var _loc8_:String = "</a>";
         var _loc13_:String = "<font color=\'#00ff00\'><u>";
         var _loc5_:String = "</font></u>";
         _loc15_ += _loc13_ + _loc9_ + "[接受邀请]" + _loc8_ + _loc5_;
         var _loc14_:DataChatMsg = new DataChatMsg();
         _loc14_.msgStr = _loc15_;
         _loc14_.channelId = _loc19_;
         _loc14_.playerID = _loc17_;
         _loc14_.playerName = _loc11_;
         ChatControl.getInstance().addChatMsg(_loc14_);
      }
      
      private static function receiveInviteResult(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("已发送邀请。");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("你不在远航房间内，请先创建房间再邀请。");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("房间不存在。");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("你邀请的玩家与你不在同一条线。");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("竞技房间无法邀请玩家。");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("剧情模式无法邀请玩家。");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("只有222线路才能观战");
         }
      }
      
      private static function receiveInviteInRoom(param1:ByteArray) : void
      {
         var _loc6_:AdventureData = null;
         var _loc17_:String = null;
         var _loc11_:PassData = null;
         if(BarracksInviteModule.getInstance().inviteCount >= 3)
         {
            trace("收到邀请但是现在邀请数量太多了");
            return;
         }
         var _loc19_:int = param1.readInt();
         var _loc12_:String = param1.readUTF();
         var _loc3_:int = param1.readInt();
         var _loc20_:int = param1.readInt();
         var _loc18_:String = param1.readUTF();
         var _loc13_:TimeData = ByteArrayUtils.readTime(param1);
         var _loc4_:int = int(ByteArrayUtilsForRead.readByte(param1));
         var _loc7_:int = RoomControl.getInstance().checkRoomType(_loc3_);
         if(_loc7_ == 8)
         {
            _loc17_ = _loc12_ + "邀请你进入<font color=\'#0000ff\'>2V2组队PK</font> ，";
         }
         else if(_loc7_ == 9)
         {
            _loc17_ = _loc12_ + "邀请你进入<font color=\'#0000ff\'>3V3组队PK</font> ，";
         }
         else if(_loc7_ == 10)
         {
            if(_loc4_ == 0)
            {
               _loc17_ = _loc12_ + "邀请你<font color=\'#0000ff\'>进行1v1校场切磋</font> ，";
            }
            else
            {
               _loc17_ = _loc12_ + "邀请你<font color=\'#0000ff\'>旁观</font> ，";
            }
         }
         else
         {
            _loc6_ = AdventureModel.getInstance().getDataById(_loc3_);
            if(_loc6_)
            {
               if(_loc6_.groupId >= 112 && _loc6_.groupId <= 114 && AdventureMapContorl.checkIsNewPlayer())
               {
                  return;
               }
               _loc17_ = _loc12_ + "邀请你进入" + _loc6_.Level + "级副本<font color=\'#0000ff\'>【" + _loc6_.title + "】</font> ，";
            }
            else
            {
               _loc11_ = GameData.g_passKeyBox.getValue(_loc3_);
               _loc17_ = _loc12_ + "邀请你进入<font color=\'#0000ff\'>【" + _loc11_.name + "】</font> ，";
            }
         }
         trace("收到房间邀请:",_loc19_,"name：",_loc12_,"type",_loc3_,"_roomSn",_loc20_,"_passWord",_loc18_);
         var _loc2_:Date = new Date(_loc13_.year,_loc13_.month - 1,_loc13_.day,_loc13_.hour,_loc13_.minute,_loc13_.second);
         var _loc10_:String = "<a href=\'event:invite," + _loc3_ + "," + _loc20_.toString() + "," + _loc18_ + "," + _loc4_ + "\'>";
         var _loc8_:String = "<a href=\'event:reject_invite\'>";
         var _loc9_:String = "</a>";
         var _loc14_:String = "<font color=\'#ff0000\'><u>";
         var _loc5_:String = "</font></u>";
         _loc17_ += _loc14_ + _loc10_ + "【接受邀请】" + _loc9_ + " " + _loc5_;
         _loc17_ = _loc17_ + " " + (_loc14_ + _loc8_ + "【拒绝邀请】" + _loc9_ + _loc5_);
         _loc17_ = _loc17_ + ("|" + _loc2_.getTime());
         var _loc16_:DataChatMsg = new DataChatMsg();
         _loc16_.msgStr = _loc17_;
         var _loc15_:ReceiveChatMsgData = new ReceiveChatMsgData();
         _loc15_.roleID = _loc19_;
         _loc15_.roleRID = 0;
         _loc15_.roleCareID = 0;
         _loc15_.roleName = _loc12_;
         _loc15_.message = _loc16_;
         _loc15_.inviteType = _loc4_;
         _loc15_.roleLevel = 0;
         ChatMessageControl.getInstance().receiverMessage(_loc15_);
         BarracksInviteModule.getInstance().addInvite(_loc19_);
      }
      
      public static function returnFriendDisErr(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("添加失败，您的屏蔽列表人数已达到上限。");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("对方不在您的屏蔽列表中。");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("发送失败，对方拒绝接受消息。");
         }
      }
      
      private static function recvAddBlacklistResp(param1:ByteArray) : void
      {
         var _loc3_:FriendRoleData = null;
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 53:
               PromptControl.getInstance().autoDestroyText("不能把自己加入黑名单！");
               break;
            case 51:
               PromptControl.getInstance().autoDestroyText("对方不在线啊！");
               break;
            case 11:
               PromptControl.getInstance().autoDestroyText("对方是你的好友，不能加入黑名单！");
               break;
            case 12:
               PromptControl.getInstance().autoDestroyText("对方已在黑名单中");
               break;
            case 20:
               PromptControl.getInstance().autoDestroyText("黑名单数量已达上限，不能再添加");
               break;
            case 1001:
               PromptControl.getInstance().autoDestroyText("对方与你有亲密关系，不能添加");
               break;
            case 0:
               _loc3_ = new FriendRoleData();
               _loc3_.id = param1.readInt();
               _loc3_.name = ByteArrayUtils.readString(param1);
               _loc3_.sex = param1.readByte();
               PromptControl.getInstance().autoDestroyText("你已成功把" + _loc3_.name + "加入黑名单");
               GameData.g_blackList.put(_loc3_.name,_loc3_);
               if(Global.g_LocalEvents.hasEventListener("black_list_update"))
               {
                  Global.g_LocalEvents.dispatchEvent(new FriendListEvent("black_list_update",_loc3_.name));
               }
         }
      }
      
      public static function handleAddRecent(param1:ByteArray) : void
      {
         var _loc2_:FriendRoleData = new FriendRoleData();
         _loc2_.id = param1.readInt();
         _loc2_.name = ByteArrayUtils.readString(param1);
         _loc2_.sex = param1.readByte();
         var _loc3_:int = param1.readInt();
         GameData.g_recentList.put(_loc2_.name,_loc2_);
         ShortcutControl.getInstance().setFriendButtonVisible();
         if(Global.g_LocalEvents.hasEventListener("recent_list_update"))
         {
            Global.g_LocalEvents.dispatchEvent(new FriendListEvent("recent_list_update",_loc2_.name));
         }
      }
      
      private static function recvAddEnemy(param1:ByteArray) : void
      {
         var _loc3_:FriendRoleData = null;
         var _loc2_:int = param1.readByte();
         switch(_loc2_)
         {
            case 0:
               _loc3_ = new FriendRoleData();
               _loc3_.id = param1.readInt();
               _loc3_.name = ByteArrayUtils.readString(param1);
               param1.readInt();
               param1.readInt();
               _loc3_.level = param1.readInt();
               param1.readInt();
               PromptControl.getInstance().autoDestroyText(_loc3_.name + "已加入你的仇人列表中");
               GameData.g_enemyList.put(_loc3_.name,_loc3_);
               if(Global.g_LocalEvents.hasEventListener("enemy_list_update"))
               {
                  Global.g_LocalEvents.dispatchEvent(new FriendListEvent("enemy_list_update",_loc3_.name));
               }
         }
      }
      
      public static function receiveTextItems(param1:ByteArray) : void
      {
         var _loc20_:int = 0;
         var _loc22_:int = 0;
         var _loc27_:int = 0;
         var _loc11_:PropBaseData = null;
         var _loc18_:RoleData = null;
         var _loc19_:uint = 0;
         var _loc23_:uint = 0;
         var _loc21_:int = 0;
         var _loc9_:int = 0;
         var _loc28_:String = null;
         var _loc12_:int = 0;
         var _loc26_:String = null;
         var _loc2_:String = null;
         var _loc13_:uint = param1.readUnsignedByte();
         var _loc14_:uint = param1.readUnsignedInt();
         var _loc5_:String = param1.readUTF();
         var _loc25_:uint = param1.readUnsignedInt();
         var _loc8_:uint = param1.readUnsignedByte();
         trace("_channel[",_loc13_,"]_pid[",_loc14_,"]_name[",_loc5_,"]_msgId[",_loc25_,"]_itemNum[",_loc8_,"]");
         var _loc6_:Array = [];
         var _loc16_:Array = [];
         var _loc10_:int = 0;
         var _loc24_:Array = [];
         var _loc3_:int = 0;
         _loc20_ = 0;
         while(_loc20_ < _loc8_)
         {
            _loc19_ = param1.readUnsignedByte();
            _loc23_ = param1.readUnsignedByte();
            trace("第",_loc20_,"组物品：_type[",_loc19_,"]_num[",_loc23_,"]");
            _loc22_ = 0;
            while(_loc22_ < _loc23_)
            {
               if(_loc19_ == 1)
               {
                  _loc9_ = param1.readInt();
                  _loc28_ = param1.readUTF();
                  _loc21_ = param1.readByte();
                  _loc27_ = _loc21_ - 1;
                  _loc6_[_loc27_] = _loc28_;
                  _loc18_ = new RoleData();
                  _loc18_.id = _loc9_;
                  _loc18_.name = _loc28_;
                  _loc24_[_loc3_] = _loc18_;
                  _loc3_++;
               }
               else if(_loc19_ == 6)
               {
                  _loc12_ = param1.readInt();
                  _loc21_ = param1.readByte();
                  _loc27_ = _loc21_ - 1;
                  _loc11_ = GameData.g_propList.getProp(_loc12_);
                  _loc16_[_loc10_] = _loc11_;
                  _loc10_++;
                  _loc6_[_loc27_] = _loc11_.name;
               }
               else if(_loc19_ == 7)
               {
                  _loc26_ = param1.readUTF();
                  _loc21_ = param1.readByte();
                  _loc27_ = _loc21_ - 1;
                  _loc6_[_loc27_] = _loc26_;
               }
               else
               {
                  _loc11_ = ByteArrayUtils.readGoodsInfoForHintText(param1);
                  _loc21_ = param1.readByte();
                  _loc27_ = _loc21_ - 1;
                  _loc6_[_loc27_] = _loc11_.name;
                  _loc16_[_loc10_] = _loc11_;
                  _loc10_++;
               }
               _loc22_++;
            }
            _loc20_++;
         }
         var _loc4_:int = param1.readInt();
         var _loc17_:Array = [];
         trace("最后的文字替换信息strNum:[",_loc4_,"]");
         _loc20_ = 0;
         while(_loc20_ < _loc4_)
         {
            _loc17_[_loc20_] = param1.readUTF();
            trace("第[",_loc20_,"]个文字[",_loc17_[_loc20_],"]");
            _loc20_++;
         }
         if(_loc4_ == 0)
         {
            _loc2_ = ChatControl.getInstance().makeUserDefinedMsg(_loc25_,_loc6_);
         }
         else
         {
            _loc2_ = ChatControl.getInstance().makeHintMsg(_loc25_);
         }
         var _loc15_:String = "";
         _loc20_ = 0;
         while(_loc20_ < _loc17_.length)
         {
            _loc15_ = "$" + (_loc20_ + 1);
            if(_loc15_ == _loc17_[_loc20_])
            {
               break;
            }
            while(_loc2_.indexOf(_loc15_) != -1)
            {
               _loc2_ = _loc2_.replace(_loc15_,_loc17_[_loc20_]);
            }
            _loc20_++;
         }
         trace("收到的消息得到的msg:",_loc2_);
         trace("_paramArr",_loc6_);
         var _loc7_:DataChatMsg = new DataChatMsg();
         if(_loc25_ == 624 || _loc25_ == 3801 || _loc25_ == 4001 || _loc25_ >= 4010 && _loc25_ <= 4016)
         {
            _loc7_.showName = false;
         }
         if(_loc13_ == 9)
         {
            if(_loc14_ == GameData.g_id)
            {
               _loc7_.suonaLevel = 0;
            }
            else
            {
               switch(int(_loc25_) - 624)
               {
                  case 0:
                     _loc7_.suonaLevel = 2;
                     break;
                  default:
                     _loc7_.suonaLevel = 3;
               }
            }
         }
         _loc7_.msgStr = _loc2_;
         _loc7_.playerArr = _loc24_;
         _loc7_.goodsArr = _loc16_;
         _loc7_.playerID = _loc14_;
         _loc7_.channelId = _loc13_;
         _loc7_.playerName = _loc5_;
         ChatControl.getInstance().addChatMsg(_loc7_);
      }
      
      private static function receiveBadNameInfo(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readByte();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("清理成功");
               if(Global.g_LocalEvents.hasEventListener("friend_list_update"))
               {
                  Global.g_LocalEvents.dispatchEvent(new FriendListEvent("friend_list_update"));
               }
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("无需要清理好友");
         }
      }
   }
}

