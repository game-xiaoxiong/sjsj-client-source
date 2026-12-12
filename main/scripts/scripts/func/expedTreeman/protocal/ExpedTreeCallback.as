package func.expedTreeman.protocal
{
   import flash.utils.ByteArray;
   import func.expedTreeman.ExpedTreemanControl;
   import func.expedTreeman.task.ExpedTreeTaskData;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   
   public class ExpedTreeCallback
   {
      
      public function ExpedTreeCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8516,receiveAllData);
         Gateway.register(8518,receiveTaskRewardRes);
         Gateway.register(8522,receiveExchangeRes);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc11_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:int = 0;
         var _loc7_:ExpedTreeTaskData = null;
         var _loc9_:ExpedTreemanControl = ExpedTreemanControl.getInatance();
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc5_-- > 0)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc11_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc7_ = _loc9_.getTaskDataByIndex(_loc2_);
            if(_loc7_)
            {
               _loc7_.rewardStatus = _loc11_;
               _loc7_.subTask.state = _loc8_;
               _loc7_.subTask.progress = _loc10_;
            }
         }
         ExpedTreemanControl.getInatance().calculateStatus();
         var _loc3_:Array = ByteArrayUtils.readArrayInfo(param1,2,2);
         ExpedTreemanControl.getInatance().receiveExchangeInfo(_loc4_,_loc3_);
      }
      
      private static function receiveTaskRewardRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               ExpedTreemanControl.getInatance().receiveReward();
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
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function receiveExchangeRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("兑换成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有兑换物品");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("达到最大兑换次数");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("元灵不够");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
   }
}

