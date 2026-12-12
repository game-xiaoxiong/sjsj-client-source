package func.sevenDay
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class SevenDayCallback
   {
      
      public function SevenDayCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9299,onReceiveAllData);
         Gateway.register(9301,onReceiveBuy);
         Gateway.register(9303,onReceiveReward);
      }
      
      private static function onReceiveAllData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         SevenDayControl.getInstance().m_lisy = [];
         var _loc4_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc3_)
         {
            _loc6_ = param1.readShort();
            _loc5_ = param1.readShort();
            SevenDayControl.getInstance().m_lisy.push([_loc6_,_loc5_]);
            _loc7_++;
         }
         SevenDayControl.getInstance().m_isUnLock = _loc4_;
         SevenDayControl.getInstance().m_signDay = _loc2_;
         SevenDayControl.getInstance().update();
         SevenDayControl.getInstance().updateRedPoint();
      }
      
      private static function onReceiveBuy(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "success":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveSevenDay");
               prompt("解锁成功");
               break;
            case 2:
               prompt("元宝不足");
               break;
            case 3:
               prompt("购买失败");
               break;
            default:
               prompt("失败" + _loc3_);
         }
      }
      
      private static function onReceiveReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "type":_loc4_,
                  "day":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveSevenDay");
               prompt("领取成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("奖励已领取");
               break;
            case 3:
               prompt("未签到");
               break;
            case 4:
               prompt("未解锁高级奖励");
               break;
            case 5:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

