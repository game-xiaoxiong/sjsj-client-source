package func.lantern.protocal
{
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.lantern.FestiveLanternControl;
   import func.lantern.floatItem.FloatItemControl;
   import func.lanternsFestival.LanternsCityExchangeControl;
   import func.riddleGame.RiddleGameControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class LanternCallback
   {
      
      public function LanternCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8425,receiveLanternData);
         Gateway.register(8433,receiveMakeLanternsRes);
         Gateway.register(8427,receiveFloatALanternRes);
         Gateway.register(8429,receiveGetALanternRes);
         Gateway.register(8431,receiveAnswerRiddleRes);
         Gateway.register(8435,receiveExchangeRes);
         Gateway.register(8437,receiveRiddleReward);
      }
      
      private static function receiveRiddleReward(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_.toString())
         {
            case "-1":
               PromptControl.getInstance().debugText("已达次数上限");
               break;
            case "0":
               PromptControl.getInstance().debugText("成功");
               break;
            case "1":
               PromptControl.getInstance().debugText("背包满");
               break;
            case "2":
               PromptControl.getInstance().debugText("物品不存在");
         }
         RiddleGameControl.getInstance().receiveRiddleReward(_loc2_);
      }
      
      private static function receiveLanternData(param1:ByteArray) : void
      {
         var _loc6_:Array = ByteArrayUtils.readArrayInfo(param1,2,2);
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:Array = ByteArrayUtils.readArrayInfo(param1,2,2);
         FestiveLanternControl.getInstance().receiveLanternInfo(_loc6_,_loc2_,_loc4_);
         LanternsCityExchangeControl.getInstance().receiveExchangeInfo(_loc3_);
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         RiddleGameControl.getInstance().receiveRiddleTime(_loc5_);
      }
      
      private static function receiveMakeLanternsRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ > 0)
         {
            FestiveLanternControl.getInstance().receiveMakeLanternSuccess(_loc2_);
         }
         else
         {
            var _loc3_:String = _loc2_.toString();
            if("-1" === _loc3_)
            {
               PromptControl.getInstance().autoDestroyText("材料不足");
            }
         }
      }
      
      private static function receiveFloatALanternRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         if(_loc2_ == 0)
         {
            FloatItemControl.getInstance().changeItemStatus(3);
         }
         else
         {
            FloatItemControl.getInstance().goOnMoving();
         }
         switch(_loc2_.toString())
         {
            case "0":
               FestiveLanternControl.getInstance().receiveSetLanternSuccess();
               break;
            case "1":
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case "2":
               PromptControl.getInstance().autoDestroyText("物品不存在");
               break;
            case "-1":
               PromptControl.getInstance().autoDestroyText("花灯不够");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("题号不对");
         }
      }
      
      private static function receiveGetALanternRes(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:String = ByteArrayUtilsForRead.readUTF(param1);
         if(_loc6_ == "")
         {
            FloatItemControl.getInstance().changeItemStatus(3);
            PromptControl.getInstance().autoDestroyText("今日猜谜次数已达上限");
            return;
         }
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:PlayerData = new PlayerData();
         _loc5_.name = _loc6_;
         if(_loc6_ == "纯猫猫")
         {
            _loc5_.vipStatus = 1;
         }
         else
         {
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            while(_loc4_-- > 0)
            {
               _loc3_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc7_ = int(ByteArrayUtilsForRead.readInt(param1));
               _loc5_.updateAttr(_loc3_,_loc7_);
            }
         }
         FestiveLanternControl.getInstance().receiveGetLantern(_loc2_,_loc5_);
      }
      
      private static function receiveAnswerRiddleRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_.toString())
         {
            case "-1":
               PromptControl.getInstance().autoDestroyText("回答错误");
               FestiveLanternControl.getInstance().closePanelGuessRiddle();
               FloatItemControl.getInstance().changeItemStatus(2);
               break;
            case "0":
               FloatItemControl.getInstance().changeItemStatus(2);
               FestiveLanternControl.getInstance().receiveAnswerRiddleRight();
               break;
            case "1":
               PromptControl.getInstance().autoDestroyText("背包满");
               FloatItemControl.getInstance().goOnMoving();
               break;
            case "2":
               PromptControl.getInstance().autoDestroyText("物品不存在");
               FloatItemControl.getInstance().changeItemStatus(2);
         }
      }
      
      private static function receiveExchangeRes(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int;
         switch(_loc4_ = int(ByteArrayUtilsForRead.readShort(param1)))
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("兑换成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Id":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveHellSevenGodExchange");
               LanternsCityExchangeControl.getInstance().afterExchangeSuccess();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("物品不存在");
               break;
            case 101:
               PromptControl.getInstance().autoDestroyText("配置表错误");
               break;
            case 102:
               PromptControl.getInstance().autoDestroyText("兑换不存在");
               break;
            case 103:
               PromptControl.getInstance().autoDestroyText("已经兑换过了");
               break;
            case 104:
               PromptControl.getInstance().autoDestroyText("【封印之灵】不够");
         }
      }
   }
}

