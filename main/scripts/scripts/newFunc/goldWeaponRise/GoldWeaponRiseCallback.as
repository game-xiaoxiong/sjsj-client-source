package newFunc.goldWeaponRise
{
   import cfg.Global;
   import data.GameData;
   import data.ServerList;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class GoldWeaponRiseCallback
   {
      
      public function GoldWeaponRiseCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5944,receiveGodWeaponRiseInfo);
         Gateway.register(5946,receiveGodWeaponRiseLottery);
         Gateway.register(5948,receiveGodWeaponRiseTaskReward);
      }
      
      private static function receiveGodWeaponRiseInfo(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         _loc7_ = 0;
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         GoldWeaponRiseControl.getInstance().lotteryList = [];
         GoldWeaponRiseControl.getInstance().taskRewardList = [];
         var _loc5_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc4_ = param1.readInt();
            _loc6_ = param1.readInt();
            GoldWeaponRiseControl.getInstance().lotteryList.push([_loc4_,_loc6_]);
            _loc7_++;
         }
         var _loc8_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc8_)
         {
            _loc3_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc10_ = param1.readInt();
            GoldWeaponRiseControl.getInstance().taskRewardList.push([_loc3_,_loc9_,_loc10_]);
            _loc7_++;
         }
         var _loc2_:Array = GoldWeaponRiseControl.getInstance().taskRewardList;
         GoldWeaponRiseControl.getInstance().updatePanel();
         GoldWeaponRiseControl.getInstance().updateSevenGodReadRedot();
      }
      
      private static function receiveGodWeaponRiseLottery(param1:ByteArray) : void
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
               ReportLogUtils.send(_loc2_,"receiveGoldWeaponRiseLotteryReward");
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
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("LOTTERY_RESPONSE_GOLDWEAPONRISE",_loc4_ - 1));
         GoldWeaponRiseControl.getInstance().updatePanel();
      }
      
      private static function receiveGodWeaponRiseTaskReward(param1:ByteArray) : void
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
               ReportLogUtils.send(_loc2_,"receiveGoldWeaponRiseTaskReward");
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
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

