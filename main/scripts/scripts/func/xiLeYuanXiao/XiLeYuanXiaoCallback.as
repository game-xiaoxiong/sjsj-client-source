package func.xiLeYuanXiao
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class XiLeYuanXiaoCallback
   {
      
      public function XiLeYuanXiaoCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9417,onReceiveAllData);
         Gateway.register(9419,onReceiveGetSignReward);
         Gateway.register(9421,onReceiveRetro);
         Gateway.register(9423,onReceiveGetTaskReward);
         Gateway.register(9425,onReceiveMakeYuanXiao);
         Gateway.register(9427,onReceiveDrawLot);
      }
      
      private static function onReceiveAllData(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc13_:int = 0;
         var _loc9_:int = 0;
         var _loc12_:int = 0;
         var _loc3_:int = 0;
         var _loc15_:int = 0;
         var _loc4_:Array = [];
         var _loc17_:Array = [];
         var _loc18_:Array = [];
         var _loc5_:int = param1.readShort();
         var _loc16_:int = param1.readShort();
         XiLeYuanXiaoControl.getInstance().m_signDay = _loc5_;
         XiLeYuanXiaoControl.getInstance().m_currentDay = _loc16_;
         var _loc14_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc14_)
         {
            _loc2_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc4_.push([_loc2_,_loc8_]);
            _loc6_++;
         }
         XiLeYuanXiaoControl.getInstance().m_materialList = _loc4_;
         var _loc10_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc10_)
         {
            _loc13_ = param1.readShort();
            _loc17_.push(_loc13_);
            _loc7_++;
         }
         XiLeYuanXiaoControl.getInstance().m_signList = _loc17_;
         var _loc11_:int = param1.readInt();
         _loc9_ = 0;
         while(_loc9_ < _loc11_)
         {
            _loc12_ = param1.readShort();
            _loc3_ = param1.readInt();
            _loc15_ = param1.readShort();
            _loc18_.push([_loc12_,_loc3_,_loc15_]);
            _loc9_++;
         }
         XiLeYuanXiaoControl.getInstance().m_taskList = _loc18_;
         XiLeYuanXiaoControl.getInstance().updatePanel();
      }
      
      private static function onReceiveGetSignReward(param1:ByteArray) : void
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
               ReportLogUtils.send(_loc2_,"receiveYuanXiao2026");
               prompt("领取成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("未签到");
               break;
            case 3:
               prompt("已领奖");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function onReceiveRetro(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               prompt("补签成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("元宝不足");
               break;
            case 3:
               prompt("没有可补签的天数了");
               break;
            default:
               prompt("失败" + _loc2_);
         }
      }
      
      private static function onReceiveGetTaskReward(param1:ByteArray) : void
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
                  "taskId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveYuanXiao2026");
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
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function onReceiveMakeYuanXiao(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readShort();
         switch(_loc2_)
         {
            case 0:
               prompt("制作成功");
               break;
            case 1:
               prompt("资源不足");
               break;
            case 2:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc2_);
         }
      }
      
      private static function onReceiveDrawLot(param1:ByteArray) : void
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
                  "lottery":_loc8_
               });
               ReportLogUtils.send(_loc3_,"receiveYuanXiao2026");
               XiLeYuanXiaoControl.getInstance().openDrawLotPanel(_loc2_);
               break;
            case 1:
               prompt("元宵不足");
               break;
            case 2:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc9_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

