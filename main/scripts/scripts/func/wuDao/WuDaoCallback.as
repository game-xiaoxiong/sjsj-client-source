package func.wuDao
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class WuDaoCallback
   {
      
      public function WuDaoCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30653,receiveAllData);
         Gateway.register(30655,receiveExchangeData);
         Gateway.register(30901,receiveTaskData);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc13_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc6_:Array = [];
         var _loc8_:Array = [];
         var _loc2_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc9_)
         {
            _loc7_ = param1.readInt();
            _loc5_ = param1.readInt();
            _loc6_[_loc7_] = _loc5_;
            _loc3_++;
         }
         var _loc10_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc10_)
         {
            _loc13_ = param1.readInt();
            _loc11_ = param1.readInt();
            _loc12_ = param1.readInt();
            _loc8_.push([_loc13_,_loc11_,_loc12_]);
            _loc4_++;
         }
         WuDaoControl.getInstance().receiveAllData(_loc2_,_loc6_,_loc8_);
         WuDaoControl.getInstance().updateWuDaoRedPoint();
      }
      
      private static function receiveExchangeData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               prompt("兑换成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "exchangeId":_loc4_,
                  "exchangeCount":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveWuDao");
               break;
            case 1:
               prompt("该兑换不存在");
               break;
            case 2:
               prompt("兑换已达上限");
               break;
            case 3:
               prompt("资源不足");
               break;
            case 4:
               prompt("背包满");
         }
      }
      
      private static function receiveTaskData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               prompt("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "taskRewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveWuDao");
               break;
            case 1:
               prompt("该任务不存在");
               break;
            case 2:
               prompt("任务已完成");
               break;
            case 3:
               prompt("背包满");
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

