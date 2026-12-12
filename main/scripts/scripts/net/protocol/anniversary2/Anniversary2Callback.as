package net.protocol.anniversary2
{
   import control.HintTextControl;
   import flash.utils.ByteArray;
   import func.anniversary2.Anniversary2Controller;
   import func.anniversary2.history.HistoryTaskData;
   import func.expedTreeman.task.ExpedTreeTaskData;
   import func.mission.DataMissionControl;
   import func.mission.MissionData;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class Anniversary2Callback
   {
      
      public function Anniversary2Callback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8578,receiveAllData);
         Gateway.register(8580,receiveTaskRewardRes);
         Gateway.register(8582,receiveExchangeRes);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc11_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:ExpedTreeTaskData = null;
         var _loc7_:MissionData = null;
         var _loc2_:HistoryTaskData = Anniversary2Controller.instance.taskData;
         var _loc10_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc4_-- > 0)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc11_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc9_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = _loc2_.getTaskDataByIndex(_loc3_);
            if(_loc6_)
            {
               _loc6_.rewardStatus = _loc11_;
               _loc6_.subTask.state = _loc8_;
               _loc6_.subTask.progress = _loc9_;
               _loc7_ = DataMissionControl.getInstance().getMissionData(_loc5_);
               if(_loc8_ == 1)
               {
                  _loc7_.state = 2;
               }
            }
         }
         _loc2_.allTaskRewardTate = _loc10_;
         Anniversary2Controller.instance.updateHistoryTask();
      }
      
      private static function receiveTaskRewardRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有任务");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("任务未完成");
               break;
            case 4:
               HintTextControl.getInstance().showBagFullMsg();
         }
      }
      
      private static function receiveExchangeRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               Anniversary2Controller.instance.taskData.allTaskRewardTate = 1;
               Anniversary2Controller.instance.updateHistoryTask();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已领取奖励了哦");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("通过神将之路全部副本才能领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满,");
               break;
            case 4:
               HintTextControl.getInstance().showBagFullMsg();
         }
      }
   }
}

