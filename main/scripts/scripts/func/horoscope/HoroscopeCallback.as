package func.horoscope
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.activity.PromptMsgCanCallBack;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   
   public class HoroscopeCallback
   {
      
      public function HoroscopeCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30631,receiveAllData);
         Gateway.register(30633,receiveLogin);
         Gateway.register(30635,receiveCardLottery);
         Gateway.register(30637,receiveReward);
         Gateway.register(30639,receiveExchange);
         Gateway.register(30647,receiveSandGlassDiscount);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc19_:int = 0;
         var _loc8_:int = 0;
         _loc19_ = 0;
         var _loc9_:int = 0;
         var _loc3_:Array = [];
         var _loc10_:Array = [];
         var _loc18_:Boolean = false;
         var _loc11_:int = param1.readInt();
         var _loc16_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         if(_loc11_ > 0 || _loc16_ > 0)
         {
            _loc18_ = true;
         }
         var _loc14_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc14_)
         {
            _loc19_ = param1.readInt();
            _loc3_.push(_loc19_);
            _loc7_++;
         }
         var _loc6_:int = param1.readInt();
         var _loc20_:int = param1.readInt();
         var _loc22_:int = param1.readInt();
         var _loc17_:int = param1.readInt();
         var _loc13_:int = param1.readInt();
         var _loc15_:int = param1.readInt();
         _loc8_ = 0;
         while(_loc8_ < _loc15_)
         {
            _loc19_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc10_[_loc19_] = _loc9_;
            _loc8_++;
         }
         var _loc12_:Object = TopButtonControl.getInstance().getActitiyDataByActId(67);
         var _loc4_:int = DateManage.getInstance().getCheckedTime().time / 1000;
         var _loc21_:Boolean = int(_loc12_["EndTime"]) - 259200 < _loc4_;
         var _loc2_:Boolean = HoroscopeControl.getInstance().m_showTip;
         if(!HoroscopeControl.getInstance().isOpen)
         {
            if(_loc21_ && _loc18_ && _loc2_)
            {
               HoroscopeControl.getInstance().openPanel();
               _prompt = new PromptMsgCanCallBack("您还有高品质道具未使用，活动将于" + CommonUtils.getChangeTimeFormat(int(_loc12_["EndTime"]),4) + "结束，请及时使用。","系统提示",1);
               _prompt.yesLabel = "好的";
               PromptWindowControl.getInstance().prompt(_prompt);
            }
         }
         HoroscopeControl.getInstance().receiveData(_loc11_,_loc16_,_loc5_,_loc6_,_loc20_,_loc22_,_loc17_,_loc13_);
         HoroscopeControl.getInstance().m_exchangeList = _loc10_;
         HoroscopeControl.getInstance().m_rewardList = _loc3_;
         HoroscopeControl.getInstance().updatePanel();
      }
      
      private static function receiveLogin(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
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
                  "loginRewardCount":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveHoroscope");
               PromptControl.getInstance().autoDestroyText("领取成功");
               HoroscopeControl.getInstance().updateGetPanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("累计登录天数不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receiveCardLottery(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Array = null;
         var _loc3_:String = "";
         HoroscopeControl.getInstance().m_cardIdList = [];
         var _loc7_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = param1.readInt();
            HoroscopeControl.getInstance().m_cardIdList.push(_loc6_);
            _loc3_ = _loc3_ + _loc6_ + ",";
            _loc5_++;
         }
         HoroscopeControl.getInstance().updatePanel();
         switch(_loc7_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "lotterySuccess":_loc7_,
                  "cardArr":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveHoroscope");
               HoroscopeControl.getInstance().startAnimation();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("次数错误");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc7_);
         }
      }
      
      private static function receiveReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         _loc2_ = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         if(_loc4_ == 300)
         {
            if(_loc3_)
            {
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "lotteryBigRewardCount":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveHoroscope");
               PromptControl.getInstance().autoDestroyText("成功领取" + _loc3_ + "次奖励");
            }
            else
            {
               PromptControl.getInstance().autoDestroyText("失败");
            }
         }
         else
         {
            switch(_loc4_)
            {
               case 0:
                  _loc2_ = new Array({
                     "lineId":ServerList.lineId,
                     "pid":GameData.me.id.toString(),
                     "name":GameData.me.name,
                     "time":CommonUtils.getTimeDesc(),
                     "server":CommonUtils.getServerDesc(),
                     "lotteryRewardSuccess":_loc4_,
                     "lotteryRewardType":_loc3_
                  });
                  ReportLogUtils.send(_loc2_,"receiveHoroscope");
                  PromptControl.getInstance().autoDestroyText("领取成功");
                  break;
               case 1:
                  PromptControl.getInstance().autoDestroyText("配置不存在");
                  break;
               case 2:
                  PromptControl.getInstance().autoDestroyText("已领奖");
                  break;
               case 3:
                  PromptControl.getInstance().autoDestroyText("次数不够");
                  break;
               case 4:
                  PromptControl.getInstance().autoDestroyText("背包满");
                  break;
               default:
                  PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
            }
         }
      }
      
      private static function receiveExchange(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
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
                  "exchangeId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveHoroscope");
               PromptControl.getInstance().autoDestroyText("兑换成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("配置不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("次数不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("道具不足");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("翻牌一千次及以上才可兑换");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receiveSandGlassDiscount(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readInt();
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
                  "disCountId":_loc4_,
                  "discountNum":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveHoroscope");
               PromptControl.getInstance().autoDestroyText("购买成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("配置不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已达到购买上限");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("购买失败");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
   }
}

