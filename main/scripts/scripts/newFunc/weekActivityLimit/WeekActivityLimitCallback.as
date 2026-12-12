package newFunc.weekActivityLimit
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class WeekActivityLimitCallback
   {
      
      public function WeekActivityLimitCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1599,receiveAllData);
         Gateway.register(1601,receiveChallengeReward);
         Gateway.register(1603,receiveSignReward);
         Gateway.register(1605,receiveLimitBuy);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc26_:int = 0;
         var _loc14_:int = 0;
         var _loc28_:int = 0;
         var _loc35_:int = 0;
         var _loc25_:int = 0;
         var _loc22_:int = 0;
         var _loc27_:int = 0;
         var _loc3_:int = 0;
         var _loc34_:int = 0;
         var _loc40_:int = 0;
         var _loc31_:int = 0;
         _loc34_ = 0;
         var _loc37_:int = 0;
         _loc31_ = 0;
         _loc34_ = 0;
         var _loc33_:int = 0;
         var _loc30_:Array = null;
         var _loc15_:int = 0;
         var _loc32_:int = 0;
         var _loc38_:int = 0;
         var _loc18_:int = 0;
         var _loc2_:int = 0;
         var _loc41_:int = 0;
         var _loc23_:int = 0;
         var _loc5_:Array = null;
         var _loc19_:int = 0;
         var _loc24_:int = 0;
         _loc38_ = 0;
         _loc18_ = 0;
         _loc2_ = 0;
         _loc41_ = 0;
         var _loc6_:Array = [];
         var _loc39_:Array = [];
         var _loc36_:Array = [];
         var _loc29_:Array = [];
         var _loc7_:Array = [];
         var _loc9_:Array = [];
         var _loc20_:Array = [];
         var _loc21_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc12_:int = param1.readInt();
         _loc26_ = 0;
         while(_loc26_ < _loc12_)
         {
            _loc14_ = param1.readInt();
            _loc28_ = param1.readInt();
            _loc6_[_loc14_] = _loc28_;
            _loc26_++;
         }
         var _loc11_:int = param1.readInt();
         _loc35_ = 0;
         while(_loc35_ < _loc11_)
         {
            _loc25_ = param1.readInt();
            _loc22_ = param1.readInt();
            _loc36_[_loc25_] = _loc22_;
            _loc35_++;
         }
         var _loc8_:int = param1.readInt();
         _loc27_ = 0;
         while(_loc27_ < _loc8_)
         {
            _loc3_ = param1.readInt();
            _loc34_ = param1.readInt();
            _loc39_[_loc3_] = _loc34_;
            _loc27_++;
         }
         var _loc10_:int = param1.readInt();
         _loc40_ = 0;
         while(_loc40_ < _loc10_)
         {
            _loc31_ = param1.readShort();
            _loc34_ = param1.readInt();
            _loc29_.push([_loc31_,_loc34_]);
            _loc40_++;
         }
         var _loc16_:int = param1.readInt();
         _loc37_ = 0;
         while(_loc37_ < _loc16_)
         {
            _loc31_ = param1.readInt();
            _loc34_ = param1.readInt();
            _loc7_.push([_loc31_,_loc34_]);
            _loc37_++;
         }
         var _loc17_:int = param1.readInt();
         _loc33_ = 0;
         while(_loc33_ < _loc17_)
         {
            _loc30_ = [];
            _loc15_ = param1.readInt();
            _loc32_ = 0;
            while(_loc32_ < _loc15_)
            {
               _loc38_ = param1.readInt();
               _loc18_ = param1.readInt();
               _loc2_ = param1.readInt();
               _loc41_ = param1.readInt();
               _loc30_.push([_loc38_,_loc18_,_loc2_,_loc41_]);
               _loc32_++;
            }
            _loc9_.push(_loc30_);
            _loc30_ = [];
            _loc33_++;
         }
         var _loc13_:int = param1.readInt();
         _loc23_ = 0;
         while(_loc23_ < _loc13_)
         {
            _loc5_ = [];
            _loc19_ = param1.readInt();
            _loc24_ = 0;
            while(_loc24_ < _loc19_)
            {
               _loc38_ = param1.readInt();
               _loc18_ = param1.readInt();
               _loc2_ = param1.readInt();
               _loc41_ = param1.readInt();
               _loc5_.push([_loc38_,_loc18_,_loc2_,_loc41_]);
               _loc24_++;
            }
            _loc20_.push(_loc5_);
            _loc5_ = [];
            _loc23_++;
         }
         WeekActivityLimitControl.getInstance().receiveData(_loc21_,_loc4_);
         WeekActivityLimitControl.getInstance().m_challengePassArr = _loc6_;
         WeekActivityLimitControl.getInstance().m_challengeRewardArr = _loc39_;
         WeekActivityLimitControl.getInstance().m_challengeCountLimitArr = _loc36_;
         WeekActivityLimitControl.getInstance().m_signRewardArr = _loc29_;
         WeekActivityLimitControl.getInstance().m_signCurrentDayArr = _loc7_;
         WeekActivityLimitControl.getInstance().m_allLimitArr = _loc9_;
         WeekActivityLimitControl.getInstance().m_selfLimitArr = _loc20_;
         WeekActivityLimitControl.getInstance().updateWeekActivityLimitReadRedot();
         WeekActivityLimitControl.getInstance().update();
      }
      
      private static function receiveChallengeReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "progress":_loc3_
               });
               ReportLogUtils.send(_loc2_,"weekActivityLimit");
               prompt("领取成功");
               break;
            case 1:
               prompt("挑战积分不足");
               break;
            case 2:
               prompt("已经领取过了");
               break;
            case 3:
               prompt("奖励不存在");
               break;
            case 4:
               prompt("背包满");
               break;
            case 5:
               prompt("活动时间未到");
         }
      }
      
      private static function receiveSignReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "signDay":_loc3_
               });
               ReportLogUtils.send(_loc2_,"weekActivityLimit");
               prompt("领取成功");
               break;
            case 1:
               prompt("已经领取过了");
               break;
            case 2:
               prompt("不满足领取条件");
               break;
            case 3:
               prompt("奖励不存在");
               break;
            case 4:
               prompt("背包满");
               break;
            case 5:
               prompt("累计登录周次数不足");
         }
      }
      
      private static function receiveLimitBuy(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         WeekActivityLimitControl.getInstance().updateExchangePanel();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "position":_loc4_,
                  "mallId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"weekActivityLimit");
               prompt("购买成功");
               break;
            case 1:
               prompt("物品错误");
               break;
            case 2:
               prompt("限购商品不存在");
               break;
            case 3:
               prompt("限购数量不足");
               break;
            case 4:
               prompt("购买已达上限");
               break;
            case 5:
               prompt("不在购买时间内");
               break;
            case 6:
               prompt("购买失败，限购商品已更新");
               break;
            case 7:
               prompt("货币不足");
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

