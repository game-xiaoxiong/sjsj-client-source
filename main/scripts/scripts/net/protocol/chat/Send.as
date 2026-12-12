package net.protocol.chat
{
   import data.DataChatMsg;
   import data.GameData;
   import data.IroleData;
   import data.friendData.FriendRoleData;
   import data.propData.ChatGoods;
   import flash.utils.ByteArray;
   import func.mission.DataMissionControl;
   import net.BufferFactory;
   import net.SendData;
   import ui.log.LogManager;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.DateManage;
   
   public class Send
   {
      
      private static const PACKAGE_STR:String = "net.protocol.chat.Send";
      
      private static const INVITE_CD:int = 30;
      
      private static var g_inviteCD:Array = [];
      
      public function Send()
      {
         super();
      }
      
      public static function sendChatLog(param1:String) : void
      {
         PromptControl.getInstance().debugText("给平台发送消息：" + param1);
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.endian = "littleEndian";
         _loc2_.writeUTFBytes(param1);
         SendData.sendLogData(_loc2_);
      }
      
      public static function requestBannedInfo() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(2331);
         SendData.sendChatData(_loc1_);
      }
      
      public static function sendChannelChat(param1:DataChatMsg) : void
      {
         var _loc2_:* = null;
         var _loc3_:ByteArray = null;
         if(DataMissionControl.getInstance().getTaskLineIsComp(9))
         {
            _loc3_ = BufferFactory.createBufferEx(2309);
            _loc3_.writeByte(param1.channelId);
            ByteArrayUtils.writeString(_loc3_,param1.msgStr);
            _loc3_.writeByte(0);
            SendData.sendChatData(_loc3_);
            trace("发送聊天：",param1.channelId,param1.msgStr);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("完成任务《讨伐！南华仙教！》后才可聊天");
         }
      }
      
      public static function sendOrbmentMessage(param1:int, param2:String) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(2317);
         _loc3_.writeInt(param1);
         _loc3_.writeUTF(param2);
         SendData.sendChatData(_loc3_);
      }
      
      public static function sendGMCommand(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(275);
         ByteArrayUtils.writeString(_loc2_,param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function readyFriendList(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(3328);
         _loc2_.writeByte(1);
         _loc2_.writeByte(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function readyBlacklist() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(3328);
         _loc1_.writeByte(2);
         SendData.sendGameData(_loc1_);
         LogManager.logTrace(" 发送请求黑名单信息");
      }
      
      public static function readyRecentlist() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(3328);
         _loc1_.writeByte(4);
         SendData.sendGameData(_loc1_);
         LogManager.logTrace(" 发送请求最近联系人列表信息");
      }
      
      public static function readyNewList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(3328);
         _loc1_.writeByte(16);
         SendData.sendGameData(_loc1_);
         LogManager.logTrace(" 发送请求新朋友列表信息");
      }
      
      public static function readyReclist() : void
      {
      }
      
      public static function addFriend(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(3331);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
         LogManager.logTrace(" 发送添加好友：",param1);
      }
      
      public static function respAddFriend(param1:int, param2:Boolean) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(3334);
         if(param2)
         {
            _loc3_.writeInt(1);
         }
         else
         {
            _loc3_.writeInt(0);
         }
         _loc3_.writeInt(param1);
         SendData.sendGameData(_loc3_);
         LogManager.logTrace(" 回复添加好友请求：",param1,param2);
      }
      
      public static function delFriend(param1:int, param2:String) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(3335);
         _loc3_.writeInt(1);
         _loc3_.writeInt(param1);
         _loc3_.writeUTF(param2);
         SendData.sendGameData(_loc3_);
         LogManager.logTrace(" 发送删除好友：",param1);
      }
      
      public static function delBlacklist(param1:int, param2:String) : void
      {
         var _loc3_:ByteArray = BufferFactory.createBufferEx(3335);
         _loc3_.writeInt(2);
         _loc3_.writeInt(param1);
         _loc3_.writeUTF(param2);
         SendData.sendGameData(_loc3_);
         LogManager.logTrace(" 发送删除黑名单：",param1);
      }
      
      public static function delEnemy(param1:int, param2:String) : void
      {
      }
      
      public static function sendMessage(param1:String, param2:DataChatMsg) : void
      {
         var _loc3_:FriendRoleData = GameData.g_friendList.getValue(param1) as FriendRoleData;
         var _loc4_:ByteArray = null;
         if(!_loc3_)
         {
            _loc3_ = GameData.g_enemyList.getValue(param1) as FriendRoleData;
         }
         if(_loc3_)
         {
            if(DataMissionControl.getInstance().getTaskLineIsComp(9))
            {
               _loc4_ = BufferFactory.createBufferEx(2305);
               _loc4_.writeInt(_loc3_.id);
               ByteArrayUtils.writeString(_loc4_,param2.msgStr);
               SendData.sendGameData(_loc4_);
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("完成任务《讨伐！南华仙教！》后才可聊天");
            }
         }
         else
         {
            _loc4_ = BufferFactory.createBufferEx(2304);
            ByteArrayUtils.writeString(_loc4_,param1);
            ByteArrayUtils.writeString(_loc4_,param2.msgStr);
            SendData.sendGameData(_loc4_);
         }
         LogManager.logTrace(" 发送私聊消息：",param1);
      }
      
      public static function sendPrivateMsg(param1:DataChatMsg) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(2307);
         ByteArrayUtils.writeString(_loc2_,param1.destPlayerName);
         ByteArrayUtils.writeString(_loc2_,param1.msgStr);
         SendData.sendChatData(_loc2_);
      }
      
      public static function findFriendByName(param1:String) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(3356);
         _loc2_.writeInt(0);
         ByteArrayUtils.writeString(_loc2_,param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function sendFriendDis(param1:IroleData) : void
      {
         var _loc2_:int = int(param1.id);
         if(_loc2_ == GameData.me.id)
         {
            PromptControl.getInstance().autoDestroyText("不能把自己加入黑名单。");
            return;
         }
         if(_loc2_ < 0)
         {
            PromptControl.getInstance().autoDestroyText("对方已离线。");
            return;
         }
         if(GameData.g_blackList.values().length >= 100)
         {
            PromptControl.getInstance().autoDestroyText("添加失败，您的黑名单列表人数已达到上限。");
            return;
         }
         var _loc3_:ByteArray = BufferFactory.createBufferEx(3341);
         _loc3_.writeInt(_loc2_);
         SendData.sendGameData(_loc3_);
      }
      
      public static function chatPing() : void
      {
      }
      
      public static function torchReq(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(3369);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getTorch(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(3361);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getLingqu(param1:int) : void
      {
         var _loc2_:ByteArray = BufferFactory.createBufferEx(3365);
         _loc2_.writeInt(param1);
         SendData.sendGameData(_loc2_);
      }
      
      public static function getTor() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(3373);
         SendData.sendGameData(_loc1_);
      }
      
      public static function sendTextMsgItems(param1:int, param2:int, param3:ChatGoods) : void
      {
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc4_:Array = null;
         var _loc7_:int = 0;
         var _loc6_:ByteArray = BufferFactory.createBufferEx(1051);
         _loc6_.writeByte(param1);
         _loc6_.writeInt(param2);
         _loc6_.writeByte(param3.num);
         trace("channelId[",param1,"]msgId[",param2,"]length[",param3.num,"]");
         _loc7_ = 0;
         while(_loc7_ < param3.num)
         {
            _loc10_ = int(param3.getDataType(_loc7_));
            _loc6_.writeByte(_loc10_);
            trace("写入类型:[",_loc10_,"]");
            _loc5_ = int(param3.getDataNum(_loc7_));
            _loc6_.writeByte(_loc5_);
            trace("写入个数:[",_loc5_,"]");
            if(_loc10_ == 0)
            {
               break;
            }
            if(_loc5_ == 0)
            {
               break;
            }
            _loc8_ = 0;
            while(_loc8_ < _loc5_)
            {
               _loc4_ = param3.getDataParam(_loc7_,_loc8_);
               if(_loc4_)
               {
                  _loc6_.writeByte(_loc4_[0]);
                  _loc9_ = 1;
                  while(_loc9_ < _loc4_.length)
                  {
                     if(_loc4_[_loc9_] is String)
                     {
                        trace("写入string:[",_loc4_[_loc9_],"]");
                        ByteArrayUtils.writeString(_loc6_,_loc4_[_loc9_]);
                     }
                     else
                     {
                        trace("写入int:[",_loc4_[_loc9_],"]");
                        _loc6_.writeInt(_loc4_[_loc9_]);
                     }
                     _loc9_++;
                  }
               }
               _loc8_++;
            }
            _loc7_++;
         }
         SendData.sendGameData(_loc6_);
      }
      
      public static function requestInviteToRoom(param1:int, param2:int = 0, param3:int = 0, param4:int = 0) : void
      {
         var _loc5_:int = 0;
         if(g_inviteCD[param1] && param4 == 0)
         {
            _loc5_ = int(g_inviteCD[param1]);
            if(_loc5_ > DateManage.getInstance().getTime().time / 1000 && _loc5_ - 30 < DateManage.getInstance().getTime().time / 1000)
            {
               PromptControl.getInstance().autoDestroyText("你已经30秒内发送过邀请了");
               return;
            }
         }
         g_inviteCD[param1] = int(DateManage.getInstance().getTime().time / 1000 + 30);
         var _loc6_:ByteArray = BufferFactory.createBufferEx(3392);
         _loc6_.writeInt(param1);
         _loc6_.writeByte(param2);
         _loc6_.writeByte(param3);
         _loc6_.writeByte(param4);
         SendData.sendGameData(_loc6_);
      }
      
      public static function requestClearList() : void
      {
         var _loc1_:ByteArray = BufferFactory.createBufferEx(3402);
         SendData.sendGameData(_loc1_);
      }
   }
}

