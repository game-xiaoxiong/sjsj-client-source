package net.protocol.childrensDay
{
   import control.HintTextControl;
   import flash.utils.ByteArray;
   import func.childrensday.ChildrensDayModule;
   import func.childrensday.river.RiverItemData;
   import func.signIn.SignInControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.childrensDay.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8801,onLogin61Reward);
         Gateway.register(8804,onMakeZongzi);
         Gateway.register(8817,onZongziMaterial);
         Gateway.register(8819,onThrowZongziResult);
         Gateway.register(8821,onThrowRewardResult);
         Gateway.register(8823,receiveThrowDumplingInfo);
      }
      
      private static function onLogin61Reward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         if(_loc2_ != 0)
         {
            if(_loc2_ > -1)
            {
               SignInControl.getInstance().showSignUpMsg(_loc2_);
            }
         }
      }
      
      private static function onMakeZongzi(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         ChildrensDayModule.getInstance().receiveMakeZongziComplete(_loc2_);
         onZongziMaterial(param1);
      }
      
      private static function onZongziMaterial(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Array = [0,0,0,0,0,0,0];
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_[_loc4_ - 30025] = _loc5_;
            _loc3_++;
         }
         ChildrensDayModule.getInstance().receiveZongziMeterial(_loc6_);
      }
      
      private static function onThrowZongziResult(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc4_ -= 1;
         var _loc2_:RiverItemData = new RiverItemData(_loc4_,_loc3_,_loc5_,_loc6_);
         ChildrensDayModule.getInstance().receiveThrowZongziResult(_loc2_);
      }
      
      private static function onThrowRewardResult(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("领取成功");
               ChildrensDayModule.getInstance().removeZongziInfo(_loc3_ - 1);
               break;
            case 2:
               HintTextControl.getInstance().showBagFullMsg();
         }
      }
      
      private static function receiveThrowDumplingInfo(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:Array = [];
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc7_ = 0;
         while(_loc7_ < _loc2_)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc3_ -= 1;
            if(_loc4_ != 0)
            {
               _loc8_[_loc3_] = new RiverItemData(_loc3_,_loc4_,_loc5_,_loc6_);
            }
            _loc7_++;
         }
         ChildrensDayModule.getInstance().receiveThrowZongziInfo(_loc8_);
      }
   }
}

