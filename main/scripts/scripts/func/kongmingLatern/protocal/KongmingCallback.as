package func.kongmingLatern.protocal
{
   import cfg.Global;
   import data.GameData;
   import data.ServerList;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.kongmingLatern.KongmingLaternControl;
   import func.kongmingLatern.data.KongmingAllData;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class KongmingCallback
   {
      
      public function KongmingCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8584,receiveAllData);
         Gateway.register(8586,receiveFire);
         Gateway.register(8588,receiveFlyALaternRes);
         Gateway.register(8590,receiveRewardRes);
         Gateway.register(8912,receiveExtraReward);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc2_:KongmingAllData = KongmingLaternControl.getInstance().allData;
         _loc2_.realActWishId = ByteArrayUtilsForRead.readUnsignedInt(param1);
         _loc2_.readActRewarded = ByteArrayUtilsForRead.readUnsignedInt(param1) == 1;
         _loc2_.fireCount = ByteArrayUtilsForRead.readUnsignedInt(param1);
         _loc2_.hasGetFire = ByteArrayUtilsForRead.readUnsignedInt(param1) == 1;
         _loc2_.todayWishTimes = ByteArrayUtilsForRead.readUnsignedInt(param1);
         _loc2_.nextWishTimeStamp = ByteArrayUtilsForRead.readUnsignedInt(param1);
         _loc2_.wishes = ByteArrayUtils.readArrayInfo(param1,2,2);
         _loc2_.totalWishTimes = ByteArrayUtilsForRead.readUnsignedInt(param1);
         _loc2_.extra = ByteArrayUtilsForRead.readUnsignedInt(param1);
         KongmingLaternControl.getInstance().refreshCurPage();
      }
      
      private static function receiveFire(param1:ByteArray) : void
      {
      }
      
      private static function receiveFlyALaternRes(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = int(ByteArrayUtilsForRead.readShort(param1)))
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "wishId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveKongMing");
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("Kongming_Latern_ShowMovie"));
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("配置ID不对");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("许愿牌不够");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("正在冷却");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            default:
               PromptControl.getInstance().debugText("错误码：" + _loc4_);
         }
      }
      
      private static function receiveRewardRes(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = int(ByteArrayUtilsForRead.readShort(param1)))
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "RewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveKongMing");
               KongmingLaternControl.getInstance().getRewardSuccess();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没中奖");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            default:
               PromptControl.getInstance().debugText("错误码：" + _loc4_);
         }
      }
      
      private static function receiveExtraReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "extraRewardId":1
               });
               ReportLogUtils.send(_loc2_,"receiveKongMing");
               KongmingLaternControl.getInstance().getRewardSuccess();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("许愿次数不足");
               break;
            default:
               PromptControl.getInstance().debugText("错误码：" + _loc3_);
         }
      }
   }
}

