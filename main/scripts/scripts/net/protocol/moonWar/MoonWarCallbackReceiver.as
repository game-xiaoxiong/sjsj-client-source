package net.protocol.moonWar
{
   import flash.utils.ByteArray;
   import func.kingdom.ghostInvasion.GhostInvasionControl;
   import func.tenguCity.TenguCityModule;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   
   public class MoonWarCallbackReceiver
   {
      
      private static const PACKAGE_STR:String = "protocol.moonWar.MoonWarCallbackReceiver";
      
      public function MoonWarCallbackReceiver()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8333,receiveMoonWarData);
         Gateway.register(8338,receiveNotifyMoonWarData);
         Gateway.register(8335,receiveExploitReward);
         Gateway.register(8337,receiveFinalReward);
      }
      
      private static function receiveMoonWarData(param1:ByteArray) : void
      {
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:Number = Number(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         TenguCityModule.getInstance().receiveMoonWarData(_loc6_,_loc5_,_loc2_,_loc3_,_loc4_);
         TenguCityModule.getInstance().updateAwardPanelByProtocal();
         GhostInvasionControl.getInstance().updateAwardPanelByProtocal();
      }
      
      private static function receiveNotifyMoonWarData(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         TenguCityModule.getInstance().receiveNotifyData(_loc2_);
      }
      
      private static function receiveExploitReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               GhostInvasionControl.getInstance().exploitRewardSuccess();
               TenguCityModule.getInstance().exploitRewardSuccess();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("出错啦，领取失败");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("昨日战功不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("出错啦，领取失败");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("今天的奖励已领取");
         }
      }
      
      private static function receiveFinalReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               TenguCityModule.getInstance().finalRewardSuccess();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("出错啦，领取失败");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经领过啦");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("还没到时间呢");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("没有参与夺月之战，领取失败");
         }
      }
   }
}

