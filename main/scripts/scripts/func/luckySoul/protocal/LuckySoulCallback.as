package func.luckySoul.protocal
{
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import flash.utils.ByteArray;
   import func.luckySoul.LuckySoulControl;
   import func.theRevenant.TheRevenantControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class LuckySoulCallback
   {
      
      public function LuckySoulCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8654,receiveLuckySoulData);
         Gateway.register(1825,receiveLotteryResult);
         Gateway.register(1829,receiveExchangeResult);
         Gateway.register(8868,receiveRewardResult);
      }
      
      private static function receiveLuckySoulData(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc7_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:Array = ByteArrayUtils.readArrayInfo(param1,2,2);
         var _loc6_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc8_ = 0;
         while(_loc8_ < _loc4_)
         {
            _loc9_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc2_.push([_loc9_,_loc10_]);
            _loc8_++;
         }
         LuckySoulControl.getInstance().m_materialNum = _loc6_;
         LuckySoulControl.getInstance().m_exchangeList = _loc2_;
         LuckySoulControl.getInstance().receiveInfo(_loc3_,_loc7_,_loc5_);
         TheRevenantControl.getInstance().updateShop(_loc6_);
      }
      
      private static function receiveLotteryResult(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc10_:String = null;
         var _loc4_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:PropBaseData = null;
         var _loc7_:Array = null;
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc13_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc12_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc9_.toString())
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "level":_loc13_
               });
               ReportLogUtils.send(_loc2_,"receiveGuaGuaLe");
               break;
            case "-3":
               PromptControl.getInstance().autoDestroyText("背包满");
         }
         var _loc11_:int = param1.readInt();
         var _loc5_:Array = [];
         _loc4_ = 0;
         while(_loc4_ < _loc11_)
         {
            _loc3_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc10_ = _loc10_ + _loc3_ + ":" + _loc6_ + "|";
            _loc8_ = GameData.g_propList.getProp(_loc3_);
            if(_loc8_)
            {
               _loc8_.curHeapNum = _loc6_;
               _loc5_.push(_loc8_);
            }
            _loc4_++;
         }
         if(_loc11_)
         {
            _loc7_ = new Array({
               "lineId":ServerList.lineId,
               "pid":GameData.me.id.toString(),
               "name":GameData.me.name,
               "time":CommonUtils.getTimeDesc(),
               "server":CommonUtils.getServerDesc(),
               "retTenStr":_loc10_
            });
            ReportLogUtils.send(_loc7_,"receiveGuaGuaLe");
         }
         LuckySoulControl.getInstance().receiveReward(_loc13_,_loc5_);
         if(_loc5_.length >= 10)
         {
            LuckySoulControl.getInstance().showRewardTen();
         }
      }
      
      private static function receiveExchangeResult(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("兑换成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ExchId":_loc4_,
                  "ExchNum":_loc5_
               });
               ReportLogUtils.send(_loc3_,"receiveSeaPickBottleExch");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("配置不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("兑换次数已达上限");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function receiveRewardResult(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc2_:int = int(ByteArrayUtilsForRead.readShort(param1));
         switch(_loc2_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "RewardId":_loc4_
               });
               ReportLogUtils.send(_loc3_,"receiveGuaGuaLe");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("次数不够");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已领奖");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
   }
}

