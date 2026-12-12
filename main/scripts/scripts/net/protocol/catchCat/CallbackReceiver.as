package net.protocol.catchCat
{
   import control.HintTextControl;
   import control.catchCat.CatchCatModule;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8200,onGetHideList);
         Gateway.register(8203,onGetMonthlyReward);
         Gateway.register(8207,onGetHideState);
         Gateway.register(8208,onGetFinishCount);
         Gateway.register(8225,onGetHideBuyResult);
         Gateway.register(5486,onGetHideSuggestResult);
      }
      
      public static function onGetHideList(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = param1.readByte();
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc7_ = param1.readInt();
            _loc4_ = param1.readInt();
            CatchCatModule.getInstance().receiveChangeState(_loc7_,_loc4_,false);
            _loc6_++;
         }
         var _loc5_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         CatchCatModule.getInstance().startId = _loc3_;
         CatchCatModule.getInstance().receiveTotalScore(_loc5_,_loc8_);
      }
      
      public static function onGetMonthlyReward(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         trace("收到每月奖励领取结果：",_loc3_,"结果",_loc2_);
         if(_loc2_ == 0)
         {
            CatchCatModule.getInstance().receiveMonthReward(_loc3_);
         }
         else if(_loc2_ == 1)
         {
            PromptControl.getInstance().autoDestroyText("背包已满，无法领取");
         }
         else if(_loc2_ == 2)
         {
            PromptControl.getInstance().autoDestroyText("解密数量未达到要求");
         }
         else if(_loc2_ == 3)
         {
            PromptControl.getInstance().autoDestroyText("已经领取过这个奖励了");
         }
      }
      
      public static function onGetHideState(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         CatchCatModule.getInstance().receiveChangeState(_loc3_,_loc2_);
      }
      
      public static function onGetFinishCount(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         CatchCatModule.getInstance().receiveTotalScore(_loc3_,_loc2_);
      }
      
      public static function onGetHideBuyResult(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = int(param1.readUnsignedByte());
         var _loc4_:int;
         switch(_loc4_ = int(param1.readUnsignedByte()))
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("购买成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("该躲猫猫不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("购买错误，该躲猫猫不可购买");
               break;
            case 3:
               HintTextControl.getInstance().showMsgById(903);
         }
      }
      
      public static function onGetHideSuggestResult(param1:ByteArray) : void
      {
         var _loc2_:int = int(param1.readUnsignedByte());
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("提交成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("你今天已经提交过题目了，明天再提交吧。");
         }
      }
   }
}

