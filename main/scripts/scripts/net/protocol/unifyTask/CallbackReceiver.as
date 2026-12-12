package net.protocol.unifyTask
{
   import flash.utils.ByteArray;
   import func.kingdom.KingdomModule;
   import func.kingdom.data.KingdomDataControl;
   import func.unifyTask.UnifyTaskModule;
   import net.Gateway;
   import net.protocol.kingdom.KingdomSend;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   
   public class CallbackReceiver
   {
      
      public function CallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8298,receiveBallData);
         Gateway.register(8300,receiveRecoverRewardRet);
         Gateway.register(8302,receiveDeployRewardRet);
         Gateway.register(8304,receiveDeployAllRet);
      }
      
      private static function receiveBallData(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc2_:Array = ByteArrayUtils.readArrayInfo(param1);
         UnifyTaskModule.getInstance().receiveInfo(_loc3_,_loc4_,_loc2_);
         KingdomModule.getInstance().update();
         KingdomModule.getInstance().resetMainButtonReward();
      }
      
      private static function receiveRecoverRewardRet(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               UnifyTaskModule.getInstance().closeRecoverPanel();
               KingdomModule.getInstance().update();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已领取");
               if(KingdomDataControl.kingdom_status == 1)
               {
                  KingdomSend.createUnifyData();
               }
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未收复所有建筑");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
      
      private static function receiveDeployRewardRet(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已领取或未获得");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
      
      private static function receiveDeployAllRet(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未收集齐七颗龙珠");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满");
         }
      }
   }
}

