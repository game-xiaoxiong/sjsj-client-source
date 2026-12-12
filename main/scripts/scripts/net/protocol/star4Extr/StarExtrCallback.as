package net.protocol.star4Extr
{
   import flash.utils.ByteArray;
   import func.starExtr.StarExtrController;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class StarExtrCallback
   {
      
      public function StarExtrCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8423,onGetStarReward);
      }
      
      private static function onGetStarReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc2_ - -2)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("没有额外奖励哦");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励数目不对哦");
               break;
            case 2:
               StarExtrController.instance.onShowReward(param1);
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("奖励物品不存在");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包格子不够，整理背包再来哦");
         }
      }
   }
}

