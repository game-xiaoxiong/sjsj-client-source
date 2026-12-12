package newFunc.signalCharge
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class signalChargeCallback
   {
      
      public function signalChargeCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30897,receiveAllData);
         Gateway.register(30899,receiveExchangeData);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = param1.readInt();
         var _loc3_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc6_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc3_.push([_loc6_,_loc2_,_loc4_]);
            _loc7_++;
         }
         signalChargeControl.getInstance().m_rewardArr = _loc3_;
         signalChargeControl.getInstance().updateSignalChargeRedPoint();
         signalChargeControl.getInstance().updatePanel();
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
               prompt("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "type":_loc4_,
                  "getCount":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveSignalCharge");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("未到达领取条件");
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

