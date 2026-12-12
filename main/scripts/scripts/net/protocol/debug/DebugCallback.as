package net.protocol.debug
{
   import debuge.DebugeManage;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class DebugCallback
   {
      
      public function DebugCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(29190,onReceiverMonAI);
         Gateway.register(29193,onReceiverMonAIUpdate);
      }
      
      private static function onReceiverMonAIRead(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_ - -2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("怪物ID： " + _loc2_ + " 没有该怪的配置");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("怪物ID： " + _loc2_ + " 找不到该怪");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("怪物ID： " + _loc2_ + " 成功");
         }
      }
      
      private static function onReceiverMonAIUpdate(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_ - -3)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("怪物ID： " + _loc2_ + " AI配置错误");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("怪物ID： " + _loc2_ + " 没有该怪的配置");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("怪物ID： " + _loc2_ + " 找不到该怪");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("怪物ID： " + _loc2_ + " 成功");
         }
      }
      
      private static function onReceiverMonAICall(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_ - -2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("怪物ID： " + _loc2_ + " 没有该怪的配置");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("怪物ID： " + _loc2_ + " 找不到该怪");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("怪物ID： " + _loc2_ + " 成功");
         }
      }
      
      private static function onReceiverMonAI(param1:ByteArray) : void
      {
         var _loc8_:String = null;
         var _loc7_:String = null;
         var _loc6_:int = 0;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:Object = {
            "MonID":_loc5_,
            "ObjId":_loc4_
         };
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc8_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc7_ = ByteArrayUtilsForRead.readUTF(param1);
            _loc2_[_loc8_] = _loc7_;
            _loc6_++;
         }
         DebugeManage.updateAIdata(_loc2_);
      }
   }
}

