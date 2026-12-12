package subFuncControl.pkReward2v2
{
   import flash.events.EventDispatcher;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class PkReward2v2Callback extends EventDispatcher
   {
      
      public function PkReward2v2Callback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8727,receive_dream_battlefield_data);
         Gateway.register(8729,onRetST_DREAM_BATTLEFIELD_REWARD);
      }
      
      private static function receive_dream_battlefield_data(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc2_.push(_loc5_);
            _loc4_++;
         }
         PkReward2v2Control.getInstance().funcData.killCount = _loc6_;
         PkReward2v2Control.getInstance().funcData.rewared = _loc2_;
         PkReward2v2Control.getInstance().updateOuterUI(1);
      }
      
      private static function onRetST_DREAM_BATTLEFIELD_REWARD(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - 1)
         {
            case 0:
               PromptControl.getInstance().debugText("奖励ID错误");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已经领取");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("杀人数不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
   }
}

