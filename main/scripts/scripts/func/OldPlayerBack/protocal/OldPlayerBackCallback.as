package func.OldPlayerBack.protocal
{
   import flash.utils.ByteArray;
   import func.OldPlayerBack.OldPlayerBackControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class OldPlayerBackCallback
   {
      
      public function OldPlayerBackCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8604,receive_old_player_back_data);
         Gateway.register(8606,onRetST_OLD_PLAYER_BACK_REWARD);
         Gateway.register(8608,onRetST_OLD_PLAYER_BACK_SIGNIN);
         Gateway.register(8764,onRetST_RECURRENCE_REWARD);
         Gateway.register(8762,receive_recurrence_data);
      }
      
      private static function receive_recurrence_data(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         OldPlayerBackControl.getInstance().receiveXunyuRewardStatus(_loc2_);
      }
      
      private static function onRetST_RECURRENCE_REWARD(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功，请在背包中双击出战");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("领取失败");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
      
      private static function receive_old_player_back_data(param1:ByteArray) : void
      {
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         OldPlayerBackControl.getInstance().receiveMainData(_loc5_,_loc4_,_loc3_,_loc2_);
      }
      
      private static function onRetST_OLD_PLAYER_BACK_REWARD(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_.toString())
         {
            case "-1":
               PromptControl.getInstance().autoDestroyText("你并不属于老玩家");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("你已经领过奖励了");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("并不是你好友");
               break;
            case "-4":
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case "0":
               PromptControl.getInstance().autoDestroyText("Welcome Back");
               OldPlayerBackControl.getInstance().receiveGetReward();
         }
      }
      
      private static function onRetST_OLD_PLAYER_BACK_SIGNIN(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_.toString())
         {
            case "-1":
               PromptControl.getInstance().autoDestroyText("你并不属于老玩家");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("签到次数已满");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("今天已经签到过了");
               break;
            case "-4":
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case "0":
               PromptControl.getInstance().autoDestroyText("签到成功，今天也要加油哦");
               OldPlayerBackControl.getInstance().receiveSignIn();
         }
      }
   }
}

