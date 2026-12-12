package func.yecha.protocal
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.MieMieYear.MieMieYearControl;
   import func.MieMieYear.data.MieMieYearExchangeData;
   import func.sportGameThird.SportGameThirdControl;
   import func.sportGameThird.data.SportExchangeData;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class YechaExchangeCallback
   {
      
      public function YechaExchangeCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(5539,receive_yecha_exchange_data);
         Gateway.register(5541,onRetST_YECHA_EXCHANGE_ITEM);
         Gateway.register(5543,onRetST_YECHA_GP_REWARD);
      }
      
      private static function onRetST_YECHA_EXCHANGE_ITEM(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int;
         switch((_loc4_ = int(ByteArrayUtilsForRead.readShort(param1))).toString())
         {
            case "-1":
               PromptControl.getInstance().autoDestroyText("兑换不存在");
               break;
            case "-2":
               PromptControl.getInstance().autoDestroyText("已兑换");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case "-4":
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               if(_loc4_ > 0)
               {
                  PromptControl.getInstance().autoDestroyText("兑换成功");
               }
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ExchangId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveYechaExchange");
         }
      }
      
      private static function onRetST_YECHA_GP_REWARD(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc3_ - -4)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("GP月份不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已兑换");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("兑换不存在");
               break;
            default:
               if(_loc3_ > 0)
               {
                  PromptControl.getInstance().autoDestroyText("领取成功" + _loc3_);
               }
         }
      }
      
      private static function receive_yecha_exchange_data(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:Array = [];
         var _loc4_:Array = [];
         count = ByteArrayUtilsForRead.readInt(param1);
         _loc6_ = 0;
         while(_loc6_ < count)
         {
            _loc5_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc4_[_loc5_] = _loc10_;
            _loc6_++;
         }
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:SportExchangeData = SportGameThirdControl.getInstance().dataExchange;
         _loc3_.exchangeRewardArr = _loc4_;
         var _loc2_:MieMieYearExchangeData = MieMieYearControl.getInstance().dataExchange;
         _loc2_.exchangeRewardArr = _loc4_;
         SportGameThirdControl.getInstance().consumeNum = _loc7_;
         var _loc8_:int = int(ByteArrayUtilsForRead.readInt(param1));
         SportGameThirdControl.getInstance().m_wubiNum = _loc8_;
         MieMieYearControl.getInstance().updatePanel(1,{"PARAM_UPDATE_INDEX":4});
         SportGameThirdControl.getInstance().updatePanel(1,{"PARAM_SUB_INDEX":4});
      }
   }
}

