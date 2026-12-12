package newFunc.dailyQuestioning
{
   import cookie.CacheData;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.kingdom.KingdomModule;
   import func.pumpkinCity.PumpkinCityModule;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class DailyQuestioningCallback
   {
      
      public static var id:int;
      
      public static var answer:int;
      
      public static var judge:int = 3;
      
      public function DailyQuestioningCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8907,receiveAskAwardData);
         Gateway.register(8909,receiveAskAwardDataAnswer);
      }
      
      private static function receiveAskAwardData(param1:ByteArray) : void
      {
         id = param1.readInt();
         answer = param1.readInt();
         var _loc2_:int = 3;
         if(answer > 0)
         {
            CacheData.getInstance().seeHellStory = 2;
            judge = param1.readInt();
            PumpkinCityModule.getInstance().update();
         }
         endTime = param1.readInt();
         DailyQuestioningControl.getInstance().statusEndTime = endTime;
         DailyQuestioningControl.getInstance().update();
      }
      
      private static function receiveAskAwardDataAnswer(param1:ByteArray) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readShort();
         DailyQuestioningControl.getInstance().update();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = TopButtonControl.getInstance().getActitiyDataByActId(39);
               if(_loc4_ == 1)
               {
                  PromptControl.getInstance().autoDestroyText(_loc2_["Param1"]);
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText(_loc2_["Param2"]);
               }
               CacheData.getInstance().seeHellStory = 2;
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "judge":(_loc4_ == 1 ? "对" : "错")
               });
               ReportLogUtils.send(_loc3_,"receiveAskAward");
               KingdomModule.getInstance().closeBelongSoulPanel();
               PumpkinCityModule.getInstance().update();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("题库空了");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("下一次解谜时间未到，请稍等");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满了");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
   }
}

