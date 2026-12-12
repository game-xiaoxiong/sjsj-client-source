package func.guardianHeart
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   
   public class GuardianHeartCallback
   {
      
      public function GuardianHeartCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9435,onReceiveAllData);
         Gateway.register(9437,onReceiveSignReward);
         Gateway.register(9439,onReceiveRetroReward);
         Gateway.register(9441,onReceiveOnlineReward);
         Gateway.register(9443,onReceiveLotteryReward);
         Gateway.register(9445,onReceiveExchangeReward);
         Gateway.register(9461,onReceiveCardData);
         Gateway.register(9463,onReceiveCardReward);
      }
      
      private static function onReceiveAllData(param1:ByteArray) : void
      {
         var _loc20_:int = 0;
         var _loc24_:int = 0;
         var _loc27_:int = 0;
         var _loc4_:int = 0;
         var _loc21_:int = 0;
         var _loc29_:int = 0;
         var _loc22_:int = 0;
         var _loc28_:int = 0;
         var _loc5_:Array = [];
         var _loc14_:Array = [];
         var _loc3_:Array = [];
         var _loc2_:Array = [];
         var _loc9_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc18_:int = param1.readShort();
         var _loc25_:int = param1.readShort();
         var _loc26_:int = param1.readShort();
         var _loc16_:int = param1.readShort();
         var _loc13_:int = param1.readInt();
         _loc20_ = 0;
         while(_loc20_ < _loc13_)
         {
            _loc24_ = param1.readShort();
            _loc5_.push(_loc24_);
            _loc20_++;
         }
         var _loc10_:int = param1.readInt();
         _loc27_ = 0;
         while(_loc27_ < _loc10_)
         {
            _loc4_ = param1.readShort();
            _loc14_.push(_loc4_);
            _loc27_++;
         }
         var _loc23_:int = param1.readShort();
         var _loc12_:int = param1.readShort();
         var _loc7_:int = param1.readInt();
         var _loc11_:int = param1.readInt();
         _loc21_ = 0;
         while(_loc21_ < _loc11_)
         {
            _loc29_ = param1.readShort();
            _loc3_.push(_loc29_);
            _loc21_++;
         }
         var _loc6_:int = param1.readShort();
         var _loc19_:int = param1.readInt();
         var _loc15_:int = param1.readInt();
         _loc22_ = 0;
         while(_loc22_ < _loc15_)
         {
            _loc28_ = param1.readShort();
            _loc2_.push(_loc28_);
            _loc22_++;
         }
         GuardianHeartControl.getInstance().m_starTime = _loc9_;
         GuardianHeartControl.getInstance().m_endTime = _loc8_;
         GuardianHeartControl.getInstance().m_weekType = _loc18_;
         GuardianHeartControl.getInstance().m_signCountWeek = _loc25_;
         GuardianHeartControl.getInstance().m_signCountTotal = _loc26_;
         GuardianHeartControl.getInstance().m_signCountTotalOther = _loc16_;
         GuardianHeartControl.getInstance().m_ifGetTitle = _loc23_;
         GuardianHeartControl.getInstance().m_onlineMinDay = _loc12_;
         GuardianHeartControl.getInstance().m_onlineMinTotal = _loc7_;
         GuardianHeartControl.getInstance().m_lotteryState = _loc6_;
         GuardianHeartControl.getInstance().m_totalLotteryCount = _loc19_;
         GuardianHeartControl.getInstance().m_exchangeReward = _loc2_;
         GuardianHeartControl.getInstance().m_onlineReward = _loc3_;
         GuardianHeartControl.getInstance().m_signReward = _loc5_;
         GuardianHeartControl.getInstance().m_signTotalReward = _loc14_;
         var _loc17_:int = DateManage.getInstance().getTime().time / 1000;
         if(_loc17_ >= _loc9_ && _loc17_ < _loc8_)
         {
            TopButtonControl.getInstance().addDynamicBtn(1081);
            GuardianHeartControl.getInstance().updatePanel();
         }
         else
         {
            TopButtonControl.getInstance().removeDynamicButton(1081);
         }
      }
      
      private static function onReceiveSignReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "signType":_loc3_,
                  "signDay":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveGuardianHeart");
               prompt("领取成功");
               break;
            case 1:
               prompt("奖励不存在");
               break;
            case 2:
               prompt("签到次数不足");
               break;
            case 3:
               prompt("已领取");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveRetroReward(param1:ByteArray) : void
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
                  "retroSuccess":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveGuardianHeart");
               prompt("补签成功");
               break;
            case 1:
               prompt("周日才能补签");
               break;
            case 2:
               prompt("本周没有可以补签的天数");
               break;
            case 3:
               prompt("元宝不足");
               break;
            default:
               prompt("失败" + _loc3_);
         }
      }
      
      private static function onReceiveOnlineReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "onlineMin":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveGuardianHeart");
               prompt("领取成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("在线时长不足");
               break;
            case 3:
               prompt("已领取");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc3_);
         }
      }
      
      private static function onReceiveLotteryReward(param1:ByteArray) : void
      {
         var _loc8_:String = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:Array = [];
         var _loc9_:int = param1.readShort();
         var _loc5_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc4_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc2_.push([_loc4_,_loc6_]);
            _loc8_ = _loc8_ + _loc4_ + ":" + _loc6_ + ",";
            _loc7_++;
         }
         switch(_loc9_)
         {
            case 0:
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "lotteryReward":_loc8_
               });
               ReportLogUtils.send(_loc3_,"receiveGuardianHeart");
               GuardianHeartControl.getInstance().openDrawLotPanel(_loc2_);
               break;
            case 1:
               prompt("祈愿次数不足");
               break;
            case 2:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc9_);
         }
      }
      
      private static function onReceiveExchangeReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         switch(_loc3_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "exchangeReward":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveGuardianHeart");
               prompt("许愿成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("祈愿次数不足");
               break;
            case 3:
               prompt("已完成许愿");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc3_);
         }
      }
      
      private static function onReceiveCardData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:Array = null;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc10_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < 5)
         {
            _loc5_ = param1.readShort();
            _loc3_ = param1.readShort();
            _loc6_ = param1.readShort();
            _loc9_ = param1.readInt();
            _loc4_ = [];
            _loc8_ = 0;
            while(_loc8_ < 8)
            {
               _loc2_ = param1.readShort();
               _loc4_.push(_loc2_);
               _loc8_++;
            }
            _loc10_.push([_loc5_,_loc3_,_loc6_,_loc9_,_loc4_]);
            _loc7_++;
         }
         GuardianHeartControl.getInstance().m_cardReward = _loc10_;
         GuardianHeartControl.getInstance().updatePanel();
      }
      
      private static function onReceiveCardReward(param1:ByteArray) : void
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
                  "cardType":_loc4_,
                  "cardDay":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveGuardianHeart");
               prompt("领取成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("未激活该周卡");
               break;
            case 3:
               prompt("未签到");
               break;
            case 4:
               prompt("无法领取额外奖励");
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

