package func.soulLevelReward.forbiddenTask
{
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   
   public class ForbiddenCallback
   {
      
      public function ForbiddenCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8386,receiveForbiddenTaskData);
         Gateway.register(8388,receiveForbiddenReward);
      }
      
      private static function receiveForbiddenTaskData(param1:ByteArray) : void
      {
         var _loc3_:Array = ByteArrayUtils.readArrayInfo(param1,1,1);
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         ForbiddenTaskControl.getInstance().receiveTaskInfo(_loc3_,_loc2_);
      }
      
      private static function receiveForbiddenReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               ForbiddenSend.requestData();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("有任务未完成，领取失败");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
   }
}

