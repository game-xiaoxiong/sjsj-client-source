package func.driveYearBeast
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.ThirteenHours.ThirteenHoursControl;
   import func.awake.AwakeControll;
   import func.lanternsFestival.LanternsCityExchangeControl;
   import func.lingJu.LingJuControl;
   import func.summerSea.SummerSeaControl;
   import net.Gateway;
   import newFunc.QixiActivity.QixiActivityControl;
   import newFunc.hellSevenGod.HellSeventGodControl;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtils;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class DriveYearBeastCallback
   {
      
      public function DriveYearBeastCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8852,receiveAllData);
         Gateway.register(8854,receiveTaskReward);
         Gateway.register(8856,receiveRefreshData);
         Gateway.register(8858,receiveExchangeReward);
         Gateway.register(8860,receiveBeast);
         Gateway.register(8862,receiveBigReward);
         Gateway.register(8864,BeastReset);
         Gateway.register(9187,recevieFire);
         Gateway.register(9189,recevieSpeed);
         Gateway.register(9227,recevieCancle);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc12_:int = 0;
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc20_:int = 0;
         var _loc10_:int = 0;
         _loc20_ = 0;
         var _loc6_:Array = [];
         var _loc19_:Array = [];
         DriveYearBeastControl.getInstance().m_proArr1 = [];
         DriveYearBeastControl.getInstance().m_proArr2 = [];
         var _loc14_:Array = [];
         var _loc7_:int = param1.readInt();
         _loc12_ = 0;
         while(_loc12_ < _loc7_)
         {
            _loc3_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc14_.push([_loc3_,_loc8_]);
            _loc12_++;
         }
         DriveYearBeastControl.getInstance().m_materialList = _loc14_;
         var _loc5_:int = param1.readInt();
         var _loc17_:Array = ByteArrayUtils.readArrayTask(param1);
         var _loc15_:Array = ByteArrayUtils.readArrayInfo(param1,2,2);
         var _loc21_:Array = [];
         var _loc2_:int = param1.readInt();
         var _loc18_:int = param1.readInt();
         _loc9_ = 0;
         while(_loc9_ < _loc18_)
         {
            _loc20_ = param1.readInt();
            DriveYearBeastControl.getInstance().m_proArr1.push(_loc20_);
            _loc9_++;
         }
         var _loc4_:int = param1.readInt();
         var _loc16_:int = param1.readInt();
         _loc10_ = 0;
         while(_loc10_ < _loc16_)
         {
            _loc20_ = param1.readInt();
            DriveYearBeastControl.getInstance().m_proArr2.push(_loc20_);
            _loc10_++;
         }
         var _loc11_:int = param1.readShort();
         var _loc13_:int = param1.readShort();
         ThirteenHoursControl.getInstance().m_canSignTodayAct = _loc13_;
         DriveYearBeastControl.getInstance().receiveAllData(_loc5_,_loc6_,_loc19_,_loc17_,_loc15_,_loc21_,_loc2_,_loc4_,_loc11_);
         LingJuControl.getInstance().update();
         QixiActivityControl.getInstance().updatePanel();
         SummerSeaControl.getInstance().update();
      }
      
      private static function receiveTaskReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               prompt("成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "taskId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveDriveYearBaest");
               DriveYearBeastControl.getInstance().updateTask();
               break;
            case 1:
               prompt("任务未完成");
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
      
      private static function receiveRefreshData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               prompt("刷新成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Refresh":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveDriveYearBaest");
               DriveYearBeastControl.getInstance().updateTask();
               LingJuControl.getInstance().update();
               break;
            case 1:
               prompt("元宝不足");
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function receiveExchangeReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         DriveYearBeastControl.getInstance().update();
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
                  "ExchangeId":_loc4_,
                  "ExchangeNum":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveDriveYearBaest");
               LanternsCityExchangeControl.getInstance().Update();
               AwakeControll.instance.onUpdate();
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("兑换次数已达上限");
               break;
            case 3:
               prompt("资源不足");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function receiveBeast(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = param1.readShort();
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readShort();
         switch(_loc6_)
         {
            case 0:
               prompt("修复成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Beast":_loc5_,
                  "count":_loc4_,
                  "pro":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveDriveYearBaest");
               DriveYearBeastControl.getInstance().update();
               DriveYearBeastControl.getInstance().updateDriveMaterial();
               break;
            case 1:
               prompt("材料或数量有误");
               break;
            case 2:
               prompt("进度满了");
               break;
            case 3:
               prompt("资源不足");
               break;
            case 4:
               prompt("进度条未满");
         }
      }
      
      private static function receiveBigReward(param1:ByteArray) : void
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
                  "BigRewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveDriveYearBaest");
               HellSeventGodControl.getInstance().updateProtectPanel();
               LanternsCityExchangeControl.getInstance().Update();
               AwakeControll.instance.onOpenAwakePanelByTag(4);
               DriveYearBeastControl.getInstance().update();
               break;
            case 1:
               prompt("奖励不存在");
               break;
            case 2:
               prompt("未达到领取条件");
               break;
            case 3:
               prompt("奖励已领取");
               break;
            case 4:
               prompt("背包满");
         }
      }
      
      private static function recevieFire(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         DriveYearBeastControl.getInstance().m_isFire = _loc3_;
         switch(_loc3_)
         {
            case 0:
               prompt("成功派遣");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "Res":_loc3_,
                  "Time":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveScorpion");
               break;
            case 1:
               prompt("派遣队列未满");
               break;
            case 2:
               prompt("当天已经派遣过了");
               break;
            case 3:
               prompt("当前派遣不可用");
         }
      }
      
      private static function recevieSpeed(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc3_)
         {
            case 0:
               prompt("放置成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "SpeedUp":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveDriveYearBaest");
               break;
            case 1:
               prompt("物品不存在");
               break;
            case 2:
               prompt("不是武魂");
               break;
            case 3:
               prompt("派遣队列已满");
               break;
            case 4:
               prompt("当前位置已有武魂");
               break;
            case 5:
               prompt("当天派遣次数已用完");
               break;
            case 6:
               prompt("派遣不可用");
               break;
            case 7:
               prompt("该武魂已在队列中");
         }
      }
      
      private static function recevieCancle(param1:ByteArray) : void
      {
         var _loc2_:int = param1.readInt();
         switch(_loc2_)
         {
            case 0:
               prompt("取消放置成功");
               break;
            case 1:
               prompt("取消失败，武魂已经出发收集情报了");
               break;
            case 2:
               prompt("该武魂不在队列中");
         }
      }
      
      private static function BeastReset(param1:ByteArray) : void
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
                  "BeastReset":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveDriveYearBaest");
               break;
            case 1:
               prompt("奖励不存在");
               break;
            case 2:
               prompt("未达到领取条件");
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

