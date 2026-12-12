package ui.inviteFriends
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class InviteFriendsCallback
   {
      
      public function InviteFriendsCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(3405,receiveInviteData);
         Gateway.register(3407,receiveInviteTaskData);
         Gateway.register(3409,receiveInviteRewardData);
         Gateway.register(3411,receiveInviteCancle);
         Gateway.register(3413,receiveInviteCharge);
      }
      
      private static function receiveInviteData(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc22_:int = 0;
         var _loc4_:String = null;
         var _loc18_:int = 0;
         var _loc20_:int = 0;
         var _loc7_:int = 0;
         var _loc14_:Array = null;
         var _loc8_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc21_:int = 0;
         _loc22_ = 0;
         _loc18_ = 0;
         _loc13_ = 0;
         var _loc10_:int = 0;
         _loc22_ = 0;
         InviteFriendsControl.getInstance().flybackRewardList = [];
         InviteFriendsControl.getInstance().taskRewardList = [];
         var _loc5_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc22_ = param1.readInt();
            _loc4_ = param1.readUTF();
            _loc18_ = param1.readShort();
            _loc20_ = param1.readShort();
            _loc7_ = param1.readInt();
            _loc14_ = [];
            _loc8_ = 0;
            while(_loc8_ < _loc7_)
            {
               _loc12_ = param1.readShort();
               _loc13_ = param1.readShort();
               _loc14_.push([_loc12_,_loc13_]);
               _loc8_++;
            }
            InviteFriendsControl.getInstance().flybackRewardList.push([_loc22_,_loc4_,_loc18_,_loc20_,_loc14_]);
            _loc14_ = [];
            _loc6_++;
         }
         var _loc2_:int = param1.readShort();
         var _loc19_:int = param1.readInt();
         _loc21_ = 0;
         while(_loc21_ < _loc19_)
         {
            _loc22_ = param1.readInt();
            _loc18_ = param1.readInt();
            _loc13_ = param1.readInt();
            InviteFriendsControl.getInstance().taskRewardList.push([_loc22_,_loc18_,_loc13_]);
            _loc21_++;
         }
         var _loc15_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc17_:Array = [];
         _loc10_ = 0;
         while(_loc10_ < _loc3_)
         {
            _loc22_ = param1.readShort();
            _loc17_.push(_loc22_);
            _loc10_++;
         }
         var _loc16_:int = param1.readShort();
         var _loc11_:Array = InviteFriendsControl.getInstance().flybackRewardList;
         var _loc9_:Array = InviteFriendsControl.getInstance().taskRewardList;
         InviteFriendsControl.getInstance().flybackNum = _loc16_;
         InviteFriendsControl.getInstance().isFlyback = _loc2_;
         InviteFriendsControl.getInstance().taskNum = _loc19_;
         InviteFriendsControl.getInstance().totalCharge = _loc15_;
         InviteFriendsControl.getInstance().chargeList = _loc17_;
         InviteFriendsControl.getInstance().updatePanel();
         InviteFriendsControl.getInstance().updateInviteFriendsReadRedot();
      }
      
      private static function receiveInviteTaskData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "TaskId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveInviteFreinds");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("任务未完成");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function receiveInviteRewardData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readShort();
         switch(_loc5_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "callbackId":_loc4_,
                  "callbackProgress":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveInviteFreinds");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经领取过了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("未完成");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function receiveInviteCancle(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         switch(_loc3_ - 1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("该玩家不能移除");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("玩家不存在");
         }
      }
      
      private static function receiveInviteCharge(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功领取");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "propId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveInviteCharge");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未达到领取条件");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
   }
}

