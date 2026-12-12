package funcFreshMan72.protocal
{
   import flash.utils.ByteArray;
   import funcFreshMan72.FreshMan72Control;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.HashMap;
   
   public class FreshManCallback
   {
      
      public function FreshManCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8495,onReceiveStart);
         Gateway.register(8496,onReceiveEnd);
         Gateway.register(8494,onReceiveData);
         Gateway.register(8498,onReceiveSubReward);
         Gateway.register(8500,onReceiveFinalReward);
      }
      
      private static function onReceiveFinalReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -3)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未完成任务");
               break;
            case 2:
               PromptControl.getInstance().debugText("已领奖");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("领取成功");
               FreshMan72Control.getInstance().afterFinalRewardSuccess();
         }
      }
      
      private static function onReceiveSubReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -4)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未完成任务");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领奖");
               break;
            case 3:
               PromptControl.getInstance().debugText("没有该奖励");
         }
         if(_loc2_ > 0)
         {
            PromptControl.getInstance().autoDestroyText("领奖成功");
            FreshMan72Control.getInstance().afterSubRewardSuccess();
         }
      }
      
      private static function onReceiveData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc16_:int = 0;
         var _loc12_:int = 0;
         var _loc8_:int = 0;
         var _loc14_:int = 0;
         var _loc2_:int = 0;
         var _loc11_:int = 0;
         var _loc3_:int = 0;
         var _loc10_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc15_:HashMap = new HashMap();
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:HashMap = new HashMap();
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc16_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc12_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc14_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            if(_loc2_ == 0)
            {
               if(_loc8_ == 1)
               {
                  _loc11_ = 1;
                  _loc4_++;
               }
               else
               {
                  _loc11_ = 0;
               }
            }
            else
            {
               _loc4_++;
               _loc11_ = 2;
            }
            _loc15_.put(_loc16_,_loc11_);
            _loc7_.put(_loc16_,_loc8_ >= 1 ? 2 : _loc14_);
            _loc6_++;
         }
         var _loc13_:int;
         _loc3_ = _loc13_ = int(ByteArrayUtilsForRead.readInt(param1));
      }
      
      private static function onReceiveEnd(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         FreshMan72Control.getInstance().receiveWhenEnd();
      }
      
      private static function onReceiveStart(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         FreshMan72Control.getInstance().receiveWhenStart();
      }
   }
}

