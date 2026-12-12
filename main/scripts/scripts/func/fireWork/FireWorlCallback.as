package func.fireWork
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class FireWorlCallback
   {
      
      public function FireWorlCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9333,onReceiveAllData);
         Gateway.register(9335,onReceiveOnlineReward);
         Gateway.register(9337,onReceiveDonate);
         Gateway.register(9339,onReceiveProReward);
         Gateway.register(9341,onReceiveDispatch);
         Gateway.register(9343,onReceiveTaskReward);
         Gateway.register(9345,onReceiveLottery);
      }
      
      private static function onReceiveAllData(param1:ByteArray) : void
      {
         var _loc21_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc22_:int = 0;
         var _loc15_:int = 0;
         var _loc31_:int = 0;
         var _loc28_:int = 0;
         var _loc29_:int = 0;
         var _loc25_:int = 0;
         var _loc3_:int = 0;
         var _loc13_:int = 0;
         var _loc4_:Array = [];
         var _loc27_:Array = [];
         var _loc30_:Array = [];
         var _loc14_:Array = [];
         var _loc12_:int = param1.readInt();
         _loc21_ = 0;
         while(_loc21_ < _loc12_)
         {
            _loc2_ = param1.readInt();
            _loc5_ = param1.readInt();
            _loc4_.push([_loc2_,_loc5_]);
            _loc21_++;
         }
         FireWorkControl.getInstance().m_materialList = _loc4_;
         var _loc19_:int = param1.readInt();
         var _loc26_:int = param1.readInt();
         _loc22_ = 0;
         while(_loc22_ < 4)
         {
            _loc15_ = param1.readShort();
            _loc27_[_loc22_] = _loc15_;
            _loc22_++;
         }
         FireWorkControl.getInstance().m_onlineRewardList = _loc27_;
         var _loc11_:int = param1.readInt();
         _loc31_ = 0;
         while(_loc31_ < _loc11_)
         {
            _loc28_ = param1.readShort();
            _loc30_.push(_loc28_);
            _loc31_++;
         }
         FireWorkControl.getInstance().m_proRewardList = _loc30_;
         var _loc9_:String = param1.readUTF();
         var _loc8_:String = param1.readUTF();
         var _loc10_:String = param1.readUTF();
         var _loc7_:int = param1.readInt();
         var _loc18_:int = param1.readShort();
         _loc29_ = 0;
         while(_loc29_ < 3)
         {
            _loc25_ = param1.readInt();
            _loc3_ = param1.readInt();
            _loc13_ = param1.readShort();
            _loc14_.push([_loc25_,_loc3_,_loc13_]);
            _loc29_++;
         }
         FireWorkControl.getInstance().m_taskRewardList = _loc14_;
         var _loc20_:int = param1.readInt();
         var _loc17_:int = param1.readShort();
         var _loc16_:int = param1.readShort();
         var _loc23_:int = param1.readShort();
         var _loc6_:int = param1.readInt();
         var _loc24_:int = param1.readShort();
         FireWorkControl.getInstance().m_deltaTime = 0;
         FireWorkControl.getInstance().receiveData(_loc19_,_loc26_,_loc9_,_loc8_,_loc10_,_loc7_,_loc18_,_loc20_,_loc17_,_loc16_,_loc23_,_loc6_,_loc24_);
      }
      
      private static function onReceiveOnlineReward(param1:ByteArray) : void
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
                  "onlineRewardIndex":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveFireWork");
               prompt("领取成功");
               break;
            case 1:
               prompt("在线时间不足");
               break;
            case 2:
               prompt("奖励已领取");
               break;
            case 3:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function onReceiveDonate(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "donateValue":_loc4_,
                  "curAllProgress":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveFireWork");
               prompt("捐赠成功");
               break;
            case 1:
               prompt("数量不足");
               break;
            default:
               prompt("失败" + _loc5_);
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
                  "proRewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveFireWork");
               prompt("领取成功");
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
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function onReceiveDispatch(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "soulId1":_loc4_,
                  "soulId2":_loc3_,
                  "soulId3":_loc6_
               });
               ReportLogUtils.send(_loc2_,"receiveFireWork");
               prompt("派遣成功");
               break;
            case 1:
               prompt("武魂数量不足");
               break;
            case 2:
               prompt("已经开始筹备了");
               break;
            case 3:
               prompt("存在重复武魂");
               break;
            case 4:
               prompt("武魂不存在");
               break;
            case 5:
               prompt("武魂无法使用");
               break;
            case 6:
               prompt("武魂战力不足1800,无法派遣");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveTaskReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "taskType":_loc4_,
                  "taskId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveFireWork");
               prompt("领取成功");
               break;
            case 1:
               prompt("奖励不存在");
               break;
            case 2:
               prompt("已领取");
               break;
            case 3:
               prompt("任务未完成");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveLottery(param1:ByteArray) : void
      {
         var _loc9_:String = null;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc10_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:Array = null;
         FireWorkControl.getInstance().lotteryResultList = [];
         var _loc8_:int;
         switch(_loc8_ = param1.readShort())
         {
            case 0:
               _loc9_ = "";
               _loc7_ = param1.readInt();
               _loc3_ = param1.readInt();
               _loc10_ = [];
               while(_loc4_ < _loc3_)
               {
                  _loc5_ = param1.readInt();
                  _loc6_ = param1.readInt();
                  _loc10_.push([_loc5_,_loc6_]);
                  _loc9_ = _loc9_ + _loc5_ + ":" + _loc6_ + ",";
                  _loc4_++;
               }
               FireWorkControl.getInstance().lotteryResultList = _loc10_;
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "lotteryType":_loc7_,
                  "lotteryCount":_loc3_,
                  "lotteryReward":_loc9_
               });
               ReportLogUtils.send(_loc2_,"receiveFireWork");
               if(_loc7_ == 1)
               {
                  prompt("点燃成功");
               }
               else
               {
                  prompt("祈福成功");
               }
               FireWorkControl.getInstance().lotteryAnimation();
               break;
            case 1:
               prompt("奖励不存在");
               break;
            case 2:
               prompt("资源不足");
               break;
            case 3:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc8_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

