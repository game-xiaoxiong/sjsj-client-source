package newFunc.hellSevenGod
{
   import cfg.Global;
   import data.GameData;
   import data.ServerList;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.lanternsFestival.LanternsCityExchangeControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class HellSevenGodCallback
   {
      
      public function HellSevenGodCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5779,receiveHellSevenGodInfo);
         Gateway.register(5785,receiveHellSevenGodTaskReward);
         Gateway.register(5781,receiveHellSevenGodReward);
         Gateway.register(5783,receiveHellSevenGodBigReward);
         Gateway.register(5795,receiveHellSevenGodLottery);
      }
      
      private static function receiveHellSevenGodInfo(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         HellSeventGodControl.getInstance().lotteryList = [];
         HellSeventGodControl.getInstance().taskRewardList = [];
         var _loc6_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         HellSeventGodControl.getInstance().lotteryList.push(_loc6_,_loc5_,_loc4_);
         var _loc8_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc8_)
         {
            _loc3_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc10_ = param1.readInt();
            HellSeventGodControl.getInstance().taskRewardList.push([_loc3_,_loc9_,_loc10_]);
            _loc7_++;
         }
         var _loc2_:Array = HellSeventGodControl.getInstance().taskRewardList;
         HellSeventGodControl.getInstance().updatePanel();
         HellSeventGodControl.getInstance().updateProtectPanel();
         HellSeventGodControl.getInstance().updateTaskPanel();
         LanternsCityExchangeControl.getInstance().Update();
         HellSeventGodControl.getInstance().updateSoulPanel();
         HellSeventGodControl.getInstance().updateSevenGodReadRedot();
      }
      
      private static function receiveHellSevenGodTaskReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               prompt("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "taskId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveHellSevenGodTaskReward");
               break;
            case 1:
               prompt("未完成条件");
               break;
            case 2:
               prompt("已经领过奖励");
               break;
            case 3:
               prompt("背包已满");
               break;
            default:
               prompt("领取失败" + _loc4_);
         }
      }
      
      private static function receiveHellSevenGodReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         _loc2_ = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readShort();
         if(_loc3_ < 8)
         {
            switch(_loc4_)
            {
               case 0:
                  prompt("领取成功");
                  _loc2_ = new Array({
                     "lineId":ServerList.lineId,
                     "pid":GameData.me.id.toString(),
                     "name":GameData.me.name,
                     "time":CommonUtils.getTimeDesc(),
                     "server":CommonUtils.getServerDesc(),
                     "Id":_loc3_
                  });
                  ReportLogUtils.send(_loc2_,"receiveHellSevenGodReward");
                  HellSeventGodControl.getInstance().updateProtectPanel();
                  LanternsCityExchangeControl.getInstance().Update();
                  break;
               case 1:
                  prompt("任务未完成");
                  break;
               case 2:
                  prompt("已激活");
                  break;
               case 3:
                  prompt("守护信物不足");
                  break;
               default:
                  prompt("领取失败" + _loc4_);
            }
         }
         else
         {
            switch(_loc4_)
            {
               case 0:
                  prompt("锻炼成功");
                  _loc2_ = new Array({
                     "lineId":ServerList.lineId,
                     "pid":GameData.me.id.toString(),
                     "name":GameData.me.name,
                     "time":CommonUtils.getTimeDesc(),
                     "server":CommonUtils.getServerDesc(),
                     "Id":_loc3_
                  });
                  ReportLogUtils.send(_loc2_,"receiveHellSevenGodReward");
                  HellSeventGodControl.getInstance().updateProtectPanel();
                  LanternsCityExchangeControl.getInstance().Update();
                  break;
               case 1:
                  prompt("锻炼未完成");
                  break;
               case 2:
                  prompt("已锻炼");
                  break;
               case 3:
                  prompt("守护信物不足");
                  break;
               default:
                  prompt("领取失败" + _loc4_);
            }
         }
      }
      
      private static function receiveHellSevenGodBigReward(param1:ByteArray) : void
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
                  "Id":"草草马"
               });
               ReportLogUtils.send(_loc2_,"receiveHellSevenGodReward");
               break;
            case 1:
               prompt("未完成");
               break;
            case 2:
               prompt("已领奖");
               break;
            case 3:
               prompt("背包已满");
               break;
            default:
               prompt("领取失败" + _loc3_);
         }
      }
      
      private static function receiveHellSevenGodLottery(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc5_:int;
         switch(_loc5_ = param1.readInt())
         {
            case 0:
               prompt("开启成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ItemId":_loc4_,
                  "BoxId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveHellSevenGodLotteryReward");
               break;
            case 1:
               prompt("宝箱类型错误");
               break;
            case 2:
               prompt("背包已满");
               break;
            case 3:
               prompt("宝箱数量不足");
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("LOTTERY_RESPONSE_SOULSOLVING",_loc4_ - 1));
         HellSeventGodControl.getInstance().updateSoulPanel();
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

