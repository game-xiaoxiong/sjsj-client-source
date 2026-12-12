package newFunc.bookAppoint
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class BookAppointPanelCallback
   {
      
      public function BookAppointPanelCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30917,receiveGetReward);
         Gateway.register(30919,receiveGetTaskReward);
         Gateway.register(30921,receiveGetProReward);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         BookAppointPanelControl.getInstance().receiveData(_loc3_,_loc2_);
      }
      
      private static function receiveBook(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("预约成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "success":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveBookAppoint");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已预约");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("预约活动已结束");
         }
      }
      
      private static function receiveGetReward(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未预约");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("器魂背包已满");
         }
      }
      
      private static function receiveGetTaskReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "taskId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveBookAppoint");
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("任务不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取奖励");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("任务未完成");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function receiveGetProReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("预约成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "proId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveBookAppoint");
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未到达领取条件");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已领取奖励");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
   }
}

