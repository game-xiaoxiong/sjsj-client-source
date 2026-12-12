package func.signGift
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.fireWork.FireWorkControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class SignGiftCallback
   {
      
      public function SignGiftCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9379,onReceiveAllData);
         Gateway.register(9381,onReceiveGetReward);
         Gateway.register(9383,onReceiveRetroReward);
         Gateway.register(9471,onReceiveGiftShop);
      }
      
      private static function onReceiveAllData(param1:ByteArray) : void
      {
         var _loc9_:int = 0;
         var _loc11_:int = 0;
         var _loc4_:int = 0;
         var _loc10_:int = 0;
         _loc11_ = 0;
         var _loc5_:Array = [];
         var _loc8_:Array = [];
         var _loc3_:int = param1.readInt();
         _loc9_ = 0;
         while(_loc9_ < _loc3_)
         {
            _loc11_ = param1.readInt();
            _loc4_ = param1.readShort();
            _loc5_.push([_loc11_,_loc4_]);
            _loc9_++;
         }
         var _loc2_:int = param1.readInt();
         _loc10_ = 0;
         while(_loc10_ < _loc2_)
         {
            _loc11_ = param1.readInt();
            _loc8_.push(_loc11_);
            _loc10_++;
         }
         var _loc6_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         SignGiftControl.getInstance().m_signDay = _loc6_;
         SignGiftControl.getInstance().m_currentDay = _loc7_;
         SignGiftControl.getInstance().m_signList = _loc5_;
         SignGiftControl.getInstance().m_totalList = _loc8_;
         SignGiftControl.getInstance().update();
         FireWorkControl.getInstance().updatePanel();
      }
      
      private static function onReceiveGetReward(param1:ByteArray) : void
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
                  "signType":_loc4_,
                  "signDay":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveSignGift");
               prompt("成功领取");
               break;
            case 1:
               prompt("奖励不存在");
               break;
            case 2:
               prompt("未签到");
               break;
            case 3:
               prompt("已领奖");
               break;
            case 4:
               prompt("签到次数不足");
               break;
            case 5:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveRetroReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "retroDay":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveSignGift");
               prompt("补签成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("已签到");
               break;
            case 3:
               prompt("元宝不足");
               break;
            case 4:
               prompt("这一天还不能补签");
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function onReceiveGiftShop(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc7_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         switch(_loc7_)
         {
            case 0:
               SignGiftControl.getInstance().m_discount = _loc6_;
               SignGiftControl.getInstance().m_cost = _loc3_;
               SignGiftControl.getInstance().m_save = _loc5_;
               SignGiftControl.getInstance().m_alertState = 1;
               SignGiftControl.getInstance().updateCelebrationAlertPanel();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "mallId":_loc4_,
                  "discount":_loc6_,
                  "costGold":_loc3_,
                  "saveGold":_loc5_
               });
               ReportLogUtils.send(_loc2_,"receiveSignGift");
               prompt("购买成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("已达到最大限购次数");
               break;
            case 3:
               prompt("元宝不足");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc7_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

