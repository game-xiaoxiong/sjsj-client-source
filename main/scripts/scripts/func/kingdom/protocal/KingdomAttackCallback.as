package func.kingdom.protocal
{
   import flash.utils.ByteArray;
   import func.kingdom.KingdomModule;
   import func.kingdom.kingdomAttack.KingdomAttackControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class KingdomAttackCallback
   {
      
      public function KingdomAttackCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30505,onRetST_UNIFY_EXPEDITION_QUIT_FIGHT);
         Gateway.register(30507,onRetGetDefenseReward);
         Gateway.register(34610,onExpeditionRevengeResult);
      }
      
      private static function onRetGetDefenseReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ == 0)
         {
            PromptControl.getInstance().autoDestroyText("领取成功");
         }
         KingdomAttackControl.getInstance().updateReportPanel();
         KingdomModule.getInstance().update(6);
      }
      
      private static function onRetST_UNIFY_EXPEDITION_START_ATTACK(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
      }
      
      private static function onRetST_UNIFY_EXPEDITION_QUIT_FIGHT(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
      }
      
      private static function onExpeditionRevengeResult(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_ - 1)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("复仇超过当日上限,请明天再来");
         }
      }
   }
}

