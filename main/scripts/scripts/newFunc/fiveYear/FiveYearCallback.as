package newFunc.fiveYear
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import newFunc.bookAppoint.BookAppointPanelControl;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class FiveYearCallback
   {
      
      public function FiveYearCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30909,receiveAllData);
         Gateway.register(30911,receiveBook);
         Gateway.register(9351,receiveLotteryData);
         Gateway.register(9353,receiveLottery);
         Gateway.register(9355,receiveLotteryReward);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc13_:int = 0;
         var _loc6_:int = 0;
         var _loc12_:int = 0;
         var _loc7_:int = param1.readShort();
         var _loc11_:int = param1.readShort();
         var _loc3_:Array = [];
         var _loc15_:Array = [];
         var _loc5_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc10_)
         {
            _loc9_ = param1.readShort();
            _loc2_ = param1.readInt();
            _loc13_ = param1.readShort();
            _loc3_.push([_loc9_,_loc2_,_loc13_]);
            _loc4_++;
         }
         var _loc14_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc8_)
         {
            _loc12_ = param1.readShort();
            _loc15_.push(_loc12_);
            _loc6_++;
         }
         BookAppointPanelControl.getInstance().m_leftTime = _loc5_;
         BookAppointPanelControl.getInstance().m_progress = _loc14_;
         BookAppointPanelControl.getInstance().m_taskList = _loc3_;
         BookAppointPanelControl.getInstance().m_rewardList = _loc15_;
         BookAppointPanelControl.getInstance().m_bookState = _loc7_;
         BookAppointPanelControl.getInstance().m_bookNum = _loc11_;
         if(_loc5_ <= 0)
         {
            TopButtonControl.getInstance().removeDynamicButton(1071);
         }
         else
         {
            TopButtonControl.getInstance().addDynamicBtn(1071);
         }
         BookAppointPanelControl.getInstance().update();
      }
      
      private static function receiveBook(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("预约成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "success":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveFiveYear");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已预约");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("预约活动已结束");
         }
      }
      
      private static function receiveLotteryData(param1:ByteArray) : void
      {
         var _loc8_:Array = [];
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readShort();
         var _loc2_:int = param1.readShort();
         var _loc10_:int = param1.readShort();
         var _loc9_:int = param1.readShort();
         var _loc7_:int = param1.readShort();
         var _loc6_:int = param1.readShort();
         _loc8_ = [_loc5_,_loc4_,_loc3_,_loc2_,_loc10_,_loc9_,_loc7_,_loc6_];
         FiveYearControl.getInstance().m_lotteryRewardList = _loc8_;
         FiveYearControl.getInstance().update();
      }
      
      private static function receiveLottery(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("祈愿成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "position":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveZhouBianLottery");
               FiveYearControl.getInstance().updateAnimation(_loc3_ - 1);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("道具不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("今日祈愿次数已满");
         }
         if(_loc4_ != 0)
         {
            FiveYearControl.getInstance().enableBtnQiYuan();
         }
      }
      
      private static function receiveLotteryReward(param1:ByteArray) : void
      {
         var _loc3_:String = null;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:Array = null;
         var _loc8_:int = param1.readShort();
         var _loc5_:int = param1.readInt();
         var _loc9_:Array = [];
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc4_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc3_ = _loc3_ + _loc4_ + ":" + _loc7_ + ",";
            _loc9_.push([_loc4_,_loc7_]);
            _loc6_++;
         }
         FiveYearControl.getInstance().m_lotteryGiftList = _loc9_;
         switch(_loc8_)
         {
            case 0:
               if(_loc5_ <= 4)
               {
                  FiveYearControl.getInstance().openLotteryPanel();
               }
               else
               {
                  FiveYearControl.getInstance().openLotteryPanelEight();
               }
               PromptControl.getInstance().autoDestroyText("成功收获");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "reward":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveZhouBianLottery");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有可领取的奖励");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
   }
}

