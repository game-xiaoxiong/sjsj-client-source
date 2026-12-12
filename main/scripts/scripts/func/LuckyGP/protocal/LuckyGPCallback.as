package func.LuckyGP.protocal
{
   import flash.utils.ByteArray;
   import func.LuckyGP.LuckyGPControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.DateManage;
   
   public class LuckyGPCallback
   {
      
      public function LuckyGPCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8465,onReceiveMainData);
         Gateway.register(8467,onReceiveStart);
         Gateway.register(8469,onReceiveReward);
      }
      
      private static function onReceiveReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc2_)
         {
            case 0:
               LuckyGPControl.getInstance().rewardSuccess();
               break;
            case 1:
               PromptControl.getInstance().debugText("未充GP");
               break;
            case 2:
               PromptControl.getInstance().debugText("背包满");
         }
      }
      
      private static function onReceiveStart(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().debugText("开始倒计时");
               break;
            case 1:
               PromptControl.getInstance().debugText("已经开始了");
               break;
            case 2:
               PromptControl.getInstance().debugText("不符合条件");
         }
      }
      
      private static function onReceiveMainData(param1:ByteArray) : void
      {
         var _loc2_:Boolean = ByteArrayUtilsForRead.readUnsignedShort(param1) == 1;
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int = int(DateManage.getInstance().getDistanceDay(DateManage.getInstance().getTime().getTime(),_loc5_ * 1000));
         LuckyGPControl.getInstance().receiveMainData(_loc2_,_loc4_,_loc3_,_loc5_);
      }
   }
}

