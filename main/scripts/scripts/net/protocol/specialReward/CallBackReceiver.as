package net.protocol.specialReward
{
   import flash.utils.ByteArray;
   import func.specialReward.SpecialRewardControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class CallBackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.specialReward.CallbackReceiver";
      
      public function CallBackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8362,onReceiveBagGiftData);
         Gateway.register(8364,onReceiveBagGiftRes);
      }
      
      private static function onReceiveBagGiftData(param1:ByteArray) : void
      {
         var _loc10_:String = null;
         var _loc11_:String = null;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc6_:Object = null;
         var _loc9_:int = 0;
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:Object = {};
         _loc8_ = 0;
         while(_loc8_ < _loc4_)
         {
            _loc6_ = {};
            _loc10_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc11_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc6_["key"] = _loc10_;
            _loc6_["des"] = _loc11_;
            _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
            if(_loc10_ == "542cb3197e0fe")
            {
               _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            }
            _loc9_ = 0;
            while(_loc9_ < _loc7_)
            {
               if(_loc9_ < 5)
               {
                  _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
                  _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
                  _loc6_[_loc3_] = _loc5_;
               }
               _loc9_++;
            }
            _loc2_[_loc10_] = _loc6_;
            _loc8_++;
         }
         SpecialRewardControl.getInstance().bagGiftData = _loc2_;
      }
      
      private static function onReceiveBagGiftRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("奖励领取成功！");
         }
      }
   }
}

