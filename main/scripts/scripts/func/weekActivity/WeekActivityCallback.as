package func.weekActivity
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.specialReward.SpecialRewardControl;
   import net.Gateway;
   import ui.newGuide.NewGuideControl;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.ByteArrayUtils;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class WeekActivityCallback
   {
      
      public function WeekActivityCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8890,receiveAllData);
         Gateway.register(8892,receiveReward);
         Gateway.register(8894,receivecardRetro);
         Gateway.register(8896,receiveCardOpen);
         Gateway.register(9202,receiveState);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         WeekActivityControl.getInstance().startTime = param1.readInt();
         trace(WeekActivityControl.getInstance().startTime);
         WeekActivityControl.getInstance().nowday = param1.readInt();
         WeekActivityControl.getInstance().freeCnt = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:Array = ByteArrayUtils.readArrayNormal(param1);
         WeekActivityControl.getInstance().signArr = _loc5_;
         if(_loc3_ == 1)
         {
            if(WeekActivityControl.getInstance().cheakRedDot())
            {
               SpecialRewardControl.getInstance().updateCount(42,1);
            }
            else
            {
               SpecialRewardControl.getInstance().updateCount(42,0);
            }
         }
         else
         {
            TopButtonControl.getInstance().removeDynamicButton(1045);
         }
         WeekActivityControl.getInstance().update();
         WeekActivityControl.getInstance().upWindowMode = _loc4_;
         if(_loc2_ == 1 && !NewGuideControl.getInstance().isInGuide() && _loc4_ == 0)
         {
            WeekActivityControl.getInstance().openPanel();
         }
      }
      
      private static function receiveReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "rewardDay":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveWeekCard");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未签到");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满,请检查背包和星魂背包");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receivecardRetro(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "day":_loc3_,
                  "money":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveWeekCard");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未开启");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("没有需要补签的");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满,请检查背包和星魂背包");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("元宝不足");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
      
      private static function receiveCardOpen(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("开启成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "openCard":1
               });
               ReportLogUtils.send(_loc2_,"receiveWeekCard");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已激活");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("不能开启");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("元宝不足");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc3_);
         }
      }
      
      private static function receiveState(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("设置成功");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc2_);
         }
      }
   }
}

