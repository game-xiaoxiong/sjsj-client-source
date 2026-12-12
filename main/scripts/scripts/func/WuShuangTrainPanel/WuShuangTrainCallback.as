package func.WuShuangTrainPanel
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import ui.soul.SoulControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class WuShuangTrainCallback
   {
      
      public function WuShuangTrainCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9357,onReceiveAllData);
         Gateway.register(9359,onReceivePass);
      }
      
      private static function onReceiveAllData(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Array = [];
         var _loc7_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc2_ = param1.readInt();
            _loc3_ = param1.readShort();
            _loc5_.push([_loc2_,_loc3_]);
            _loc6_++;
         }
         WuShuangTrainControl.getInstance().m_passList = _loc5_;
         WuShuangTrainControl.getInstance().update();
      }
      
      private static function onReceivePass(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         switch(_loc3_)
         {
            case 0:
               AdventureMapContorl.getInstance().openToPass(_loc2_);
               WuShuangTrainControl.getInstance().closePanel();
               SoulControl.getInstance().closePanel();
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("还未通关前置关卡");
               break;
            case 3:
               prompt("武魂不满足解锁条件");
               break;
            default:
               prompt("失败" + _loc3_);
         }
      }
      
      private static function onReceiveReward(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "passId":_loc2_
               });
               ReportLogUtils.send(_loc3_,"receiveWuShuangTrain");
               prompt("领取成功");
               break;
            case 1:
               prompt("未通关该副本");
               break;
            case 2:
               prompt("已领取");
               break;
            case 3:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

