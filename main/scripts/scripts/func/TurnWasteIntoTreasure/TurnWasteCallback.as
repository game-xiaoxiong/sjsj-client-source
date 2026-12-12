package func.TurnWasteIntoTreasure
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class TurnWasteCallback
   {
      
      public function TurnWasteCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8870,receiveAllData);
         Gateway.register(8872,receiveTaskReward);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         TurnWasteControl.getInstance().m_remainNum = _loc2_;
         TurnWasteControl.getInstance().update();
      }
      
      private static function receiveTaskReward(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc9_:int = param1.readShort();
         var _loc5_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc10_:Array = [];
         var _loc8_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc8_)
         {
            _loc3_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc10_.push([_loc3_,_loc4_]);
            _loc6_++;
         }
         switch(_loc9_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "exchangeId":_loc10_,
                  "type":_loc5_,
                  "id":_loc7_
               });
               ReportLogUtils.send(_loc2_,"receiveOldItemExchang");
               TurnWasteControl.getInstance().clean();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("道具失败");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("次数不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("幸运值不在兑换范围内");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc9_);
         }
      }
   }
}

