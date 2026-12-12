package func.fixGun
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class FixGunCallback
   {
      
      public function FixGunCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8838,receiveFixGunInfo);
         Gateway.register(8840,receiveFixGunLotteryReward);
         Gateway.register(8842,receiveFixGunExchange);
         Gateway.register(8844,receiveFixGunRemainingSoul);
         Gateway.register(8846,receiveFixGunBigReward);
      }
      
      private static function receiveFixGunInfo(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc3_:Array = ByteArrayUtils.readArrayInfo(param1,2,2);
         var _loc4_:Array = ByteArrayUtils.readArrayInfo(param1,2,2);
         FixGunControl.getInstance().receiveAllData(_loc2_,_loc3_,_loc4_);
         FixGunControl.getInstance().update();
      }
      
      private static function receiveFixGunLotteryReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               prompt("抽取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "LotteryReward":_loc3_
               });
               ReportLogUtils.send(_loc2_,"FixGunReward");
               FixGunControl.getInstance().play(_loc3_);
               break;
            case 1:
               prompt("道具不足");
               break;
            default:
               prompt("领取失败" + _loc4_);
         }
      }
      
      private static function receiveFixGunExchange(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               prompt("兑换成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "RewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"FixGunReward");
               break;
            case 1:
               prompt("兑换错误");
               break;
            case 2:
               prompt("兑换次数满了");
               break;
            case 3:
               prompt("图纸不足");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("领取失败" + _loc4_);
         }
      }
      
      private static function receiveFixGunRemainingSoul(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               prompt("兑换成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "SecondReward":1
               });
               ReportLogUtils.send(_loc2_,"FixGunReward");
               break;
            case 1:
               prompt("图纸不足");
               break;
            case 2:
               prompt("背包满");
               break;
            default:
               prompt("领取失败" + _loc4_);
         }
      }
      
      private static function receiveFixGunBigReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               prompt("兑换成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "BigReward":1
               });
               ReportLogUtils.send(_loc2_,"FixGunReward");
               break;
            case 1:
               prompt("图纸不足");
               break;
            case 2:
               prompt("背包满");
               break;
            default:
               prompt("领取失败" + _loc3_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

