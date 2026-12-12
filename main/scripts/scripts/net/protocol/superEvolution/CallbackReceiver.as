package net.protocol.superEvolution
{
   import flash.utils.ByteArray;
   import func.superEvolution.SuperEvolutionModule;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class CallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "net.protocol.superEvolution.CallbackReceiver";
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5703,recevieEvolutionPlayerData);
         Gateway.register(5706,receiveEvolRes);
      }
      
      private static function recevieEvolutionPlayerData(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc9_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc9_[_loc6_] = _loc7_;
            _loc5_++;
         }
         _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc3_)
         {
            _loc2_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_[_loc2_] = _loc8_;
            _loc5_++;
         }
         SuperEvolutionModule.getInstance().receivePlayerInfo(_loc9_,_loc4_);
      }
      
      private static function receiveEvolRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               SuperEvolutionModule.getInstance().update();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未选定超进化的武魂");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("超进化方向错误");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("超进化失败");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("武魂等级不足50级，无法进行超进化");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("武魂超进化限定时间已过，无法进行超进化。");
         }
      }
   }
}

