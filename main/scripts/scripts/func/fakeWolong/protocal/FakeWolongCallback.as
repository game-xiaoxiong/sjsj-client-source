package func.fakeWolong.protocal
{
   import control.HintTextControl;
   import flash.utils.ByteArray;
   import func.fakeWolong.FakeWolongModule;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class FakeWolongCallback
   {
      
      public function FakeWolongCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8447,receiveFakeWolongData);
         Gateway.register(8449,receiveFalseTowerReward);
      }
      
      private static function receiveFakeWolongData(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         FakeWolongModule.getInstance().receiveNewData(_loc2_);
      }
      
      private static function receiveFalseTowerReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -3)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("你已经领取过奖励，无法再次领取");
               break;
            case 1:
               HintTextControl.getInstance().showBagFullMsg();
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("还有材料没有收集齐，请先集齐所有材料");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("领取成功");
         }
      }
   }
}

