package func.drawlots
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class DrawLotsCallback
   {
      
      public function DrawLotsCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9385,onReceiveAllData);
         Gateway.register(9387,onReceiveLottery);
         Gateway.register(9389,onReceiveTaskReward);
         Gateway.register(9391,onReceiveAreaReward);
         Gateway.register(9393,onReceiveProReward);
      }
      
      private static function onReceiveAllData(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc12_:int = 0;
         var _loc17_:int = 0;
         var _loc13_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc19_:int = 0;
         var _loc21_:int = 0;
         var _loc15_:Array = [];
         var _loc20_:Array = [];
         var _loc4_:Array = [];
         var _loc10_:Array = [];
         var _loc5_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc22_:int = param1.readInt();
         var _loc18_:int = param1.readShort();
         var _loc16_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc16_)
         {
            _loc12_ = param1.readShort();
            _loc17_ = param1.readInt();
            _loc13_ = param1.readShort();
            _loc15_.push([_loc12_,_loc17_,_loc13_]);
            _loc6_++;
         }
         DrawLotsControl.getInstance().m_taskList = _loc15_;
         _loc7_ = 0;
         while(_loc7_ < 24)
         {
            _loc3_ = param1.readShort();
            _loc20_.push(_loc3_);
            _loc7_++;
         }
         DrawLotsControl.getInstance().m_pingtuList = _loc20_;
         var _loc11_:int = param1.readInt();
         _loc8_ = 0;
         while(_loc8_ < _loc11_)
         {
            _loc9_ = param1.readShort();
            _loc4_.push(_loc9_);
            _loc8_++;
         }
         DrawLotsControl.getInstance().m_areaList = _loc4_;
         var _loc14_:int = param1.readInt();
         _loc19_ = 0;
         while(_loc19_ < _loc14_)
         {
            _loc21_ = param1.readShort();
            _loc10_.push(_loc21_);
            _loc19_++;
         }
         DrawLotsControl.getInstance().m_lotteryList = _loc10_;
         DrawLotsControl.getInstance().receiveData(_loc5_,_loc2_,_loc22_,_loc18_);
      }
      
      private static function onReceiveLottery(param1:ByteArray) : void
      {
         var _loc8_:String = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:Array = [];
         var _loc9_:int = param1.readShort();
         var _loc5_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc5_)
         {
            _loc4_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc2_.push([_loc4_,_loc6_]);
            _loc8_ = _loc8_ + _loc4_ + ":" + _loc6_ + ",";
            _loc7_++;
         }
         switch(_loc9_)
         {
            case 0:
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "lotteryReward":_loc8_
               });
               ReportLogUtils.send(_loc3_,"receiveDrawLotsLottery");
               DrawLotsControl.getInstance().openLotPanel(_loc2_);
               break;
            case 1:
               prompt("没有抽签次数");
               break;
            case 2:
               prompt("冷却时间未到");
               break;
            case 3:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc9_);
         }
      }
      
      private static function onReceiveTaskReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "taskId":_loc3_,
                  "pingtu":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveDrawLots");
               DrawLotsControl.getInstance().Animation(_loc4_);
               prompt("领取成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("奖励已领取");
               break;
            case 3:
               prompt("任务未完成");
               break;
            case 4:
               prompt("拼图已全部集齐");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveAreaReward(param1:ByteArray) : void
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
                  "areaId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveDrawLots");
               prompt("领取成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("奖励已领取");
               break;
            case 3:
               prompt("未集齐当前区块的拼图");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function onReceiveProReward(param1:ByteArray) : void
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
                  "proId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveDrawLots");
               prompt("领取成功");
               break;
            case 1:
               prompt("奖励不存在");
               break;
            case 2:
               prompt("未到达领取条件");
               break;
            case 3:
               prompt("已领取");
               break;
            case 4:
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

