package net.protocol.inviteFriends
{
   import control.ui.ChatControl;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.inviteFriends.InviteFriendsControl;
   import ui.inviteFriends.InviteFriendsData;
   import ui.mainUI.MainUIContorl;
   import ui.prompt.PromptControl;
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
         Gateway.register(3375,onReward);
         Gateway.register(3378,onGetReward);
         Gateway.register(3389,onGetNewPlayer);
         Gateway.register(3391,onJionGame);
      }
      
      public static function onReward(param1:ByteArray) : void
      {
         var _loc5_:String = null;
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:int = int(param1.readUnsignedByte());
         if(_loc4_ == 1)
         {
            _loc5_ = param1.readUTF();
            InviteFriendsData.name = _loc5_;
         }
         else if(_loc4_ == 2)
         {
            _loc5_ = param1.readUTF();
            InviteFriendsData.name = _loc5_;
         }
         else if(_loc4_ == 3)
         {
            _loc3_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc10_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc7_ = param1.readInt();
            InviteFriendsData.inviteTotal = _loc8_;
            InviteFriendsData.rewardArr[0] = _loc3_;
            InviteFriendsData.rewardArr[1] = _loc9_;
            InviteFriendsData.rewardArr[2] = _loc10_;
            InviteFriendsData.rewardArr[3] = _loc6_;
            InviteFriendsControl.getInstance().updateBtn();
            if(_loc7_ == 1)
            {
               ChatControl.getInstance().sendUserDefinedChannelMsg(11,"【" + GameData.me.name + "】" + "成功邀请3个好友入驻，我们《神将世界》兵力大增，变得更热闹啦！",null);
            }
            else if(_loc7_ == 2)
            {
               ChatControl.getInstance().sendUserDefinedChannelMsg(11,"【" + GameData.me.name + "】" + "成功邀请20个好友入驻，光荣获得邀请大使时装，快去祝贺他吧",null);
            }
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "inviteTotal":_loc8_
            });
            ReportLogUtils.send(_loc2_,"receiveInviteFriend");
         }
      }
      
      public static function onGetReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         if(_loc3_ == 0)
         {
            InviteFriendsData.rewardArr[_loc4_ - 1] = 2;
            PromptControl.getInstance().autoDestroyText("领取成功！");
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "rewardId":_loc4_
            });
            ReportLogUtils.send(_loc2_,"receiveInviteFriend");
            InviteFriendsControl.getInstance().updateBtn();
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("领取失败！");
         }
      }
      
      public static function onGetNewPlayer(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("领取失败！");
         }
         else if(_loc2_ == 1)
         {
            PromptControl.getInstance().autoDestroyText("领取2000绑定铜币成功！");
         }
         else if(_loc2_ == 2)
         {
            PromptControl.getInstance().autoDestroyText("领取1000能量成功！");
         }
      }
      
      public static function onJionGame(param1:ByteArray) : void
      {
         var _loc3_:String = param1.readUTF();
         var _loc2_:int = param1.readInt();
         InviteFriendsData.newPlayerName = _loc3_;
         InviteFriendsData.inviteTotal = _loc2_;
         InviteFriendsData.tipPanelType = 1;
         MainUIContorl.getInstance().hasInviteFriendsInfo();
      }
   }
}

