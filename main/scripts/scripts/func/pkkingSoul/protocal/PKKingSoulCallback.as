package func.pkkingSoul.protocal
{
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.room.PKKing.PKKingControl;
   import utils.ByteArrayUtilsForRead;
   
   public class PKKingSoulCallback
   {
      
      public function PKKingSoulCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8451,onReceiveMainData);
         Gateway.register(8452,onReceiveAdd);
         Gateway.register(8454,onReceiveReward);
      }
      
      private static function onReceiveReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - -3)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已经领取过了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("战意不够");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("成功");
               PKKingControl.getInstance().receiveSoulRewardSuccess();
         }
      }
      
      private static function onReceiveAdd(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         PKKingControl.getInstance().receiveAddFight(_loc2_);
      }
      
      private static function onReceiveMainData(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         PKKingControl.getInstance().receiveSoulMainData(_loc3_,_loc2_,_loc4_);
      }
   }
}

