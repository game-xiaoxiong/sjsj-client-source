package net.protocol.movetostop
{
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.movetostop.MoveToStopControll;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class MoveToStopCallback
   {
      
      public function MoveToStopCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5519,receiveMoveToStopData);
         Gateway.register(5521,receiveMoveToStopMatch);
         Gateway.register(5523,receiveMoveToStopCancelMatch);
         Gateway.register(5524,receiveMoveToStopPassBegin);
         Gateway.register(5526,receiveMoveToStopPassData);
         Gateway.register(5525,receiveMoveToStopPassEnd);
      }
      
      private static function receiveMoveToStopData(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         MoveToStopControll.instance.iTodayJoinNum = _loc2_;
      }
      
      private static function receiveMoveToStopMatch(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("超过每日最大次数");
               MoveToStopControll.instance.isMatch = false;
               break;
            case 2:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("已在匹配中");
            case 3:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("活动还未开启");
         }
      }
      
      private static function receiveMoveToStopCancelMatch(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyTextAtMousePosition("成功");
               MoveToStopControll.instance.isMatch = false;
               MoveToStopControll.instance.isRequestMatch = false;
         }
      }
      
      private static function receiveMoveToStopPassBegin(param1:ByteArray) : void
      {
         MoveToStopControll.instance.isMoveToStopPass = true;
      }
      
      private static function receiveMoveToStopPassData(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         MoveToStopControll.instance.updateTsTamp(_loc2_,_loc3_);
      }
      
      private static function receiveMoveToStopPassEnd(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc5_:Array = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:Array = [];
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc5_ = [];
            _loc5_.push(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc5_.push(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc5_.push(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc5_.push(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc5_.push(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc4_.push(_loc5_);
            _loc3_++;
         }
         MoveToStopControll.instance.isMoveToStopPass = false;
         MoveToStopControll.instance.arrEvaluateData = _loc4_;
      }
   }
}

