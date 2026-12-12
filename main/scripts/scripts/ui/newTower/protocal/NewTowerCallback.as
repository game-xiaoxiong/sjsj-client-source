package ui.newTower.protocal
{
   import control.pass.PassControl;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.newTower.NewTowerControl;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class NewTowerCallback
   {
      
      public function NewTowerCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5501,onReceiveNewTowerData);
         Gateway.register(5502,onReceiveExitPass);
         Gateway.register(5504,onReceiveYestReward);
         Gateway.register(5507,onReceiveClueReward);
         Gateway.register(5499,onReceiveNextScene);
         Gateway.register(5509,onReceiveOpenDoor);
         Gateway.register(5511,onReceiveRestart);
         Gateway.register(5532,onRetCleanOut);
      }
      
      private static function onRetCleanOut(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("扫荡成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("不是GP");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("先通关，再扫荡");
               break;
            case 3:
               PromptControl.getInstance().debugText("没有这个奖励");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("钥匙不够");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function onReceiveRestart(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc2_ - -4)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("跳伞失败");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("元宝不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("海拔太低，无法使用降落伞");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("请完成当次战斗再使用降落伞");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("安全着落");
         }
      }
      
      private static function onReceiveNextScene(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().debugText("进入下一层");
               break;
            case 1:
               PromptControl.getInstance().debugText("钥匙不足以进入下一层");
               break;
            case 2:
               PromptControl.getInstance().debugText("背包满");
         }
      }
      
      private static function onReceiveClueReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().debugText("领取成功");
               NewTowerControl.getInstance().receiveClueReward();
               break;
            case 1:
               PromptControl.getInstance().debugText("线索不够");
               break;
            case 2:
               PromptControl.getInstance().debugText("背包满");
         }
      }
      
      private static function onReceiveYestReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().debugText("领取成功");
               NewTowerControl.getInstance().receiveYestReward();
               break;
            case 1:
               PromptControl.getInstance().debugText("已领取");
               break;
            case 2:
               PromptControl.getInstance().debugText("昨天没有奖励可领");
               break;
            case 3:
               PromptControl.getInstance().debugText("背包满");
         }
      }
      
      private static function onReceiveExitPass(param1:ByteArray) : void
      {
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         NewTowerControl.getInstance().receiveExitPass(_loc3_,_loc2_);
         PassControl.getInstance().isSuccess = true;
      }
      
      private static function onReceiveNewTowerData(param1:ByteArray) : void
      {
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc7_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc9_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc2_:Boolean = ByteArrayUtilsForRead.readUnsignedShort(param1) == 0;
         var _loc8_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc10_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         NewTowerControl.getInstance().receiveMainData(_loc6_,_loc3_,_loc7_,_loc9_,_loc2_,_loc8_,_loc10_,_loc4_,_loc5_);
      }
      
      private static function onReceiveOpenDoor(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc2_)
         {
            case 0:
               NewTowerControl.getInstance().afterOpenDoorSuccess();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("钥匙不够");
               NewTowerControl.getInstance().afterOpenDoorFail();
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("该层不需要钥匙");
               NewTowerControl.getInstance().afterOpenDoorFail();
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满，无法领取开门奖励");
               NewTowerControl.getInstance().afterOpenDoorFail();
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("选择的奖励不对");
               NewTowerControl.getInstance().afterOpenDoorFail();
         }
      }
   }
}

