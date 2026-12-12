package func.lingJu
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.story.NewStoryModule;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class LingJuCallback
   {
      
      public function LingJuCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8874,receiveAllData);
         Gateway.register(8876,receiveBuildPlatform);
         Gateway.register(8878,receiveBuildReduceTime);
         Gateway.register(8880,receiveBuildReward);
         Gateway.register(8882,receiveExchange);
         Gateway.register(8884,receiveToast);
         Gateway.register(8886,receiveBigReward);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc10_:Array = [];
         var _loc7_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         _loc10_.push(_loc4_,_loc5_,_loc2_);
         LingJuControl.getInstance().receiveAllData(_loc7_,_loc3_,_loc6_,_loc8_,_loc9_,_loc10_);
         LingJuControl.getInstance().update();
      }
      
      private static function receiveBuildPlatform(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc7_:Array = [_loc4_,_loc5_,_loc3_];
         switch(_loc6_)
         {
            case 0:
               prompt("材料放入成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "taskId":_loc7_
               });
               ReportLogUtils.send(_loc2_,"receiveLingJuData");
               break;
            case 1:
               prompt("修建未完成");
               break;
            case 2:
               prompt("已完成");
               break;
            case 3:
               prompt("资源不足");
               break;
            default:
               prompt("失败" + _loc6_);
         }
      }
      
      private static function receiveBuildReduceTime(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               prompt("加速成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "requestTime":_loc4_,
                  "realTime":_loc5_,
                  " costGold":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveLingJuData");
               LingJuControl.getInstance().update();
               break;
            case 1:
               prompt("已经建造完成");
               break;
            case 2:
               prompt("元宝不足");
               break;
            default:
               prompt("失败" + _loc6_);
         }
      }
      
      private static function receiveBuildReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               prompt("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "BuildReward":1
               });
               ReportLogUtils.send(_loc2_,"receiveLingJuData");
               break;
            case 1:
               prompt("未完成");
               break;
            case 2:
               prompt("已领奖");
               break;
            case 3:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc3_);
         }
      }
      
      private static function receiveExchange(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc7_:Array = [_loc4_,_loc5_,_loc3_];
         switch(_loc6_)
         {
            case 0:
               prompt("兑换成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ExchangeList":_loc7_
               });
               ReportLogUtils.send(_loc2_,"receiveLingJuData");
               break;
            case 1:
               prompt("奖励领取");
               break;
            case 2:
               prompt("资源不足");
               break;
            case 3:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc6_);
         }
      }
      
      private static function receiveToast(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               prompt("醉酒程度+" + _loc3_);
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "LingJuToast":_loc4_,
                  "LingJuNowToast":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveLingJuData");
               LingJuControl.getInstance().update();
               break;
            case 1:
               prompt("铜雀台奖励未领取");
               break;
            case 2:
               prompt("敬酒奖励已领取");
               break;
            case 3:
               prompt("进度已满");
               break;
            case 4:
               prompt("资源不足");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function receiveBigReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               prompt("成功收下");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "LingJuBigReward":1
               });
               ReportLogUtils.send(_loc2_,"receiveLingJuData");
               NewStoryModule.getInstance().startStory(500091);
               break;
            case 1:
               prompt("无法召唤");
               break;
            case 2:
               prompt("已领取");
               break;
            case 3:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc3_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

