package net.protocol.testQuestion
{
   import flash.utils.ByteArray;
   import func.testQuestion.TestQuestionControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegester() : void
      {
         Gateway.register(8306,receiveZhangfeiTestData);
         Gateway.register(8308,receiveGetQuestionRes);
         Gateway.register(8310,receiveAnswerQuestionRes);
      }
      
      private static function receiveZhangfeiTestData(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc7_:Vector.<int> = new Vector.<int>();
         _loc5_ = 0;
         while(_loc5_ < 3)
         {
            _loc7_[_loc5_] = ByteArrayUtilsForRead.readInt(param1);
            _loc5_++;
         }
         TestQuestionControl.getInstance().receiveTestData(_loc6_,_loc2_,_loc7_,_loc4_,_loc3_);
      }
      
      private static function receiveGetQuestionRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("你已经提交过押金了");
               break;
            case 2:
               PromptControl.getInstance().debugText("错误抵押");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("元宝不足");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("答题次数已达上限");
         }
      }
      
      private static function receiveAnswerQuestionRes(param1:ByteArray) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc4_ == 0)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readShort(param1));
            _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
            TestQuestionControl.getInstance().receiveGoldReturn(_loc2_,_loc3_);
         }
         else
         {
            PromptControl.getInstance().autoDestroyText("你没有抵押元宝");
         }
      }
   }
}

