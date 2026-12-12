package func.HiddenTreasure
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class HiddenTreasureCallback
   {
      
      public function HiddenTreasureCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30625,receiveAllData);
         Gateway.register(30627,receiveExchange);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Array = [];
         var _loc2_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = param1.readInt();
            _loc6_.push(_loc5_);
            _loc4_++;
         }
         HiddenTreasureControl.getInstance().nums = _loc2_;
         HiddenTreasureControl.getInstance().exchangeList = _loc6_;
         HiddenTreasureControl.getInstance().updatePanel();
      }
      
      private static function receiveExchange(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("兑换成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "success":_loc4_,
                  "soulId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveHiddenTreasure");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("兑换不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("兑换次数已达上限");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满或礼包获得达到上限");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
   }
}

