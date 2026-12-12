package newFunc.chargeReward
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class ChargeRewardCallback
   {
      
      public function ChargeRewardCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9242,receiveAllData);
         Gateway.register(9244,receiveReward);
         Gateway.register(9246,receiveReplay);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         ChargeRewardControl.getInstance().m_rewardList = [];
         var _loc5_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = param1.readInt();
            ChargeRewardControl.getInstance().m_rewardList.push(_loc3_);
            _loc4_++;
         }
         ChargeRewardControl.getInstance().m_chargeGold = _loc5_;
         ChargeRewardControl.getInstance().replayType = _loc6_;
         ChargeRewardControl.getInstance().update();
      }
      
      private static function receiveReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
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
                  "rewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveChargeReward");
               break;
            case 1:
               prompt("未达到领取条件");
               break;
            case 2:
               prompt("未重置");
               break;
            case 3:
               prompt("背包满");
         }
      }
      
      private static function receiveReplay(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               prompt("重置成功");
               break;
            case 1:
               prompt("你还有奖励未领取哦");
               break;
            case 2:
               prompt("已经重置过了");
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

