package func.newYearCharge
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   
   public class NewYearChargeCallback
   {
      
      private static var isFirstData:Boolean = true;
      
      public function NewYearChargeCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9429,onReceiveAllData);
         Gateway.register(9431,onReceiveGetReward);
      }
      
      private static function onReceiveAllData(param1:ByteArray) : void
      {
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Array = [];
         var _loc11_:int = param1.readInt();
         var _loc6_:int = param1.readShort();
         var _loc7_:int = param1.readShort();
         var _loc8_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         _loc9_ = 0;
         while(_loc9_ < _loc4_)
         {
            _loc5_ = param1.readShort();
            _loc2_.push(_loc5_);
            _loc9_++;
         }
         var _loc10_:Boolean = true;
         if(isFirstData)
         {
            isFirstData = false;
            _loc10_ = _loc4_ < 7;
         }
         NewYearChargeControl.getInstance().m_totalCharge = _loc11_;
         NewYearChargeControl.getInstance().m_isOpen = _loc6_;
         NewYearChargeControl.getInstance().m_signDay = _loc7_;
         NewYearChargeControl.getInstance().m_endTime = _loc8_;
         NewYearChargeControl.getInstance().m_signList = _loc2_;
         var _loc12_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc3_:int = _loc8_ - _loc12_;
         if(_loc3_ <= 0 || !_loc10_)
         {
            TopButtonControl.getInstance().removeDynamicButton(1080);
         }
         else
         {
            NewYearChargeControl.getInstance().updatePanel();
         }
      }
      
      private static function onReceiveGetReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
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
               ReportLogUtils.send(_loc2_,"receiveNewYearCharge");
               prompt("领取成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("未签到");
               break;
            case 3:
               prompt("已经领取过奖励");
               break;
            case 4:
               prompt("背包满");
               break;
            case 5:
               prompt("未解锁充值好礼");
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

