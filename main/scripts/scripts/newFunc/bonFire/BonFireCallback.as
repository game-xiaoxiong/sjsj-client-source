package newFunc.bonFire
{
   import control.AchieveRewardControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import func.GeneralRanking.GeneralRankingControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class BonFireCallback
   {
      
      public function BonFireCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9002,receiveBonFireStatus);
         Gateway.register(9003,receiveCookDrinkProgress);
         Gateway.register(9005,receiveCookDrinkReward);
         Gateway.register(9007,receiveBonFireAnswerData);
         Gateway.register(9009,receiveQuestionAnswer);
         Gateway.register(9011,receiveBonFireAnswerRank);
         Gateway.register(9013,receiveBonFireToastData);
         Gateway.register(9015,receiveToastReward);
         Gateway.register(9017,receiveBonFireToast);
      }
      
      private static function receiveBonFireStatus(param1:ByteArray) : void
      {
         var _loc4_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc3_:Boolean = _loc4_ == 1;
         if(BonFireControl.getInstance().isOpen != _loc3_)
         {
            BonFireControl.getInstance().isOpen = _loc3_;
            BonFireControl.getInstance().updateBonFireStatus();
            if(_loc3_)
            {
               TopButtonControl.getInstance().addDynamicBtn(78);
            }
            else
            {
               TopButtonControl.getInstance().removeDynamicButton(78);
            }
         }
         BonFireControl.getInstance().rewardCount = _loc2_;
         BonFireControl.getInstance().updateBonFirePanel();
      }
      
      private static function receiveCookDrinkProgress(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         trace("_progress = " + _loc2_);
         trace("_status = " + _loc4_);
         BonFireControl.getInstance().progress = _loc2_;
         BonFireControl.getInstance().rewardStatus = _loc4_;
         BonFireControl.getInstance().rewardTime = _loc3_;
         BonFireControl.getInstance().autoDrink = false;
         BonFireControl.getInstance().updateCookDrinkStatus();
      }
      
      private static function receiveCookDrinkReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         BonFireControl.getInstance().rewardCount = _loc3_;
         BonFireControl.getInstance().autoDrink = false;
         switch(_loc4_)
         {
            case 0:
               prompt("品尝美酒，活力+10点");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "count":_loc3_
               });
               ReportLogUtils.send(_loc2_,"cookDrinkReward");
               break;
            case 1:
               prompt("活力已达180点上限");
               break;
            case 2:
               prompt("美酒已过期");
               break;
            case 3:
               prompt("活动未开启");
               break;
            case 4:
               prompt("今日品酒次数已达上限");
               break;
            default:
               prompt("品酒失败" + _loc4_);
         }
      }
      
      private static function receiveBonFireAnswerData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         BonFireControl.getInstance().answerStatus = param1.readInt();
         BonFireControl.getInstance().statusEndTime = param1.readInt();
         var _loc3_:int = param1.readInt();
         BonFireControl.getInstance().selectAnswerIndex = param1.readInt();
         BonFireControl.getInstance().answerIndex = param1.readInt();
         BonFireControl.getInstance().answerReward = param1.readInt();
         BonFireControl.getInstance().questionIndex = param1.readInt();
         BonFireControl.getInstance().answerFinish = BonFireControl.getInstance().answerStatus == 3;
         if(_loc3_ != BonFireControl.getInstance().questionId)
         {
            BonFireControl.getInstance().selectAnswerIndex = 0;
            BonFireControl.getInstance().checkShowAnswerRed();
         }
         else if(BonFireControl.getInstance().answerIndex > 0)
         {
            _loc2_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "answerIndex":BonFireControl.getInstance().answerIndex,
               "questionId":_loc3_,
               "mySelect":BonFireControl.getInstance().selectAnswerIndex,
               "questIndex":BonFireControl.getInstance().questionIndex,
               "status":BonFireControl.getInstance().answerStatus
            });
            ReportLogUtils.send(_loc2_,"bonFireAnswerData");
         }
         BonFireControl.getInstance().checkShowAnswerRed();
         BonFireControl.getInstance().questionId = _loc3_;
         BonFireControl.getInstance().updateAswerPanel();
         BonFireControl.getInstance().updateBonFireStatus();
      }
      
      private static function receiveBonFireAnswerRank(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc2_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_.push([param1.readInt(),param1.readInt(),param1.readUTF(),param1.readInt()]);
            _loc4_++;
         }
         GeneralRankingControl.getInstance().updateAnswerRank(_loc2_,_loc5_);
      }
      
      private static function receiveQuestionAnswer(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         BonFireControl.getInstance().selectAnswerIndex = _loc4_;
         switch(_loc5_)
         {
            case 0:
               if(_loc4_ > 0)
               {
                  prompt("回答成功");
               }
               else
               {
                  BonFireControl.getInstance().openAnswerPanel();
               }
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "answerIndex":_loc4_,
                  "questionId":BonFireControl.getInstance().questionId
               });
               ReportLogUtils.send(_loc2_,"playerAnswerQuestion");
               break;
            case 1:
               prompt("已开启答题");
               break;
            case 2:
               prompt("题目不存在");
               break;
            case 3:
               prompt("已回答过该问题");
               break;
            case 4:
               prompt("已回答过该问题");
               break;
            default:
               prompt("回答失败" + _loc5_);
         }
         BonFireControl.getInstance().refreshSelectAnswer();
      }
      
      private static function receiveBonFireToastData(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         BonFireControl.getInstance().toastStatus = _loc3_;
         BonFireControl.getInstance().toastProgress = param1.readInt();
         BonFireControl.getInstance().myToastValue = param1.readInt();
         BonFireControl.getInstance().toastTime = param1.readInt();
         BonFireControl.getInstance().toastRewardStatus = param1.readInt();
         trace("toastRewardStatus 11 = " + BonFireControl.getInstance().toastRewardStatus);
         var _loc2_:Array = new Array({
            "lineId":ServerList.lineId,
            "pid":GameData.me.id.toString(),
            "name":GameData.me.name,
            "time":CommonUtils.getTimeDesc(),
            "server":CommonUtils.getServerDesc(),
            "toastProgress":BonFireControl.getInstance().toastProgress,
            "myToastValue":BonFireControl.getInstance().myToastValue,
            "toastRewardStatus":BonFireControl.getInstance().toastRewardStatus
         });
         ReportLogUtils.send(_loc2_,"bonFireTotasData");
         BonFireControl.getInstance().refreshToast();
      }
      
      private static function receiveToastReward(param1:ByteArray) : void
      {
         var _loc4_:PropBaseData = null;
         var _loc2_:Array = null;
         var _loc6_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               prompt("领取奖励成功");
               _loc4_ = GameData.g_propList.getProp(_loc3_);
               _loc4_.curHeapNum = _loc5_;
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "count":_loc5_,
                  "itemId":_loc3_,
                  "itemName":_loc4_.name
               });
               ReportLogUtils.send(_loc2_,"receiveToastReward");
               BonFireControl.getInstance().toastRewardStatus = 2;
               AchieveRewardControl.getInstance().openOneInfoPanel(_loc4_);
               break;
            case 1:
               prompt("活动未开启");
               break;
            case 2:
               prompt("已领取过奖励");
               break;
            case 3:
               prompt("未敬酒，无法领取奖励");
               break;
            case 4:
               prompt("背包已满");
               break;
            default:
               prompt("领取失败" + _loc6_);
         }
         BonFireControl.getInstance().refreshToast();
      }
      
      private static function receiveBonFireToast(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         BonFireControl.getInstance().toastProgress = _loc4_;
         BonFireControl.getInstance().myToastValue = _loc5_;
         switch(_loc6_)
         {
            case 0:
               prompt("敬酒成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "itemId":_loc3_,
                  "progress":_loc4_,
                  "myValue":_loc5_
               });
               ReportLogUtils.send(_loc2_,"toastSuccess");
               break;
            case 1:
               prompt("道具不足");
               break;
            case 2:
               prompt("活动未开启");
               break;
            default:
               prompt("敬酒失败" + _loc6_);
         }
         BonFireControl.getInstance().refreshToast();
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

