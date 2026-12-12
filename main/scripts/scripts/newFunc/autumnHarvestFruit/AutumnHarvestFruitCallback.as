package newFunc.autumnHarvestFruit
{
   import cfg.Global;
   import control.practiceTower.PracticeTowerControl;
   import data.GameData;
   import data.ServerList;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.ThirteenHours.ThirteenHoursControl;
   import func.ThirteenHours.TimeTravelCorridor.TimeTravelCorridorControl;
   import func.fashionRoom.FashionRoomControl;
   import func.kingdom.KingdomModule;
   import func.kingdom.PlayerKingdomControl;
   import func.zhenZhangLiao.ZhenZhangLiaoControl;
   import net.Gateway;
   import newFunc.DrigBottle.DrigBottleControl;
   import ui.adventure.AdventureMapContorl;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class AutumnHarvestFruitCallback
   {
      
      public function AutumnHarvestFruitCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8934,onReceiverAutumnHarvestFruitTaskData);
         Gateway.register(8936,onReceiverAutumnHarvestFruitTaskReward);
         Gateway.register(8938,onReceiverAutumnHarvestFruitExchData);
         Gateway.register(8940,onReceiverAutumnHarvestFruitExch);
         Gateway.register(8999,onReceiverAutumnHarvestFruit);
         Gateway.register(9001,onReceiverAutumnHarvestFruitReward);
         Gateway.register(9248,onReceiverSign);
         Gateway.register(9285,onReceiverBottleData);
         Gateway.register(9287,onReceiverBottleReward);
      }
      
      private static function onReceiverAutumnHarvestFruitTaskData(param1:ByteArray) : void
      {
         var _loc17_:int = 0;
         var _loc6_:Array = null;
         var _loc21_:int = 0;
         var _loc13_:int = 0;
         var _loc23_:int = 0;
         var _loc19_:int = 0;
         var _loc29_:int = 0;
         var _loc12_:String = null;
         var _loc16_:int = 0;
         var _loc22_:int = 0;
         var _loc18_:int = 0;
         var _loc24_:int = 0;
         var _loc3_:int = 0;
         var _loc26_:int = 0;
         var _loc28_:int = 0;
         var _loc2_:Array = [];
         var _loc5_:Array = [];
         var _loc8_:Array = [];
         var _loc4_:Array = [];
         var _loc27_:int = param1.readInt();
         var _loc11_:int = param1.readInt();
         _loc17_ = 0;
         while(_loc17_ < 3)
         {
            _loc6_ = [];
            _loc21_ = 0;
            while(_loc21_ < 6)
            {
               _loc13_ = param1.readShort();
               _loc23_ = param1.readShort();
               _loc6_.push([_loc13_,_loc23_]);
               _loc21_++;
            }
            _loc2_.push(_loc6_);
            _loc17_++;
         }
         var _loc7_:int = param1.readInt();
         _loc19_ = 0;
         while(_loc19_ < _loc7_)
         {
            _loc29_ = param1.readShort();
            _loc12_ = param1.readUTF();
            _loc16_ = param1.readInt();
            _loc5_.push([_loc12_,_loc16_,_loc29_]);
            _loc19_++;
         }
         var _loc9_:int = param1.readInt();
         _loc22_ = 0;
         while(_loc22_ < _loc9_)
         {
            _loc18_ = param1.readShort();
            _loc24_ = param1.readInt();
            _loc8_.push([_loc18_,_loc24_]);
            _loc22_++;
         }
         var _loc30_:int = param1.readShort();
         var _loc15_:int = param1.readShort();
         var _loc10_:int = param1.readShort();
         TimeTravelCorridorControl.getInstance().m_timeScore = _loc27_;
         TimeTravelCorridorControl.getInstance().m_curLine = _loc30_;
         TimeTravelCorridorControl.getInstance().m_curPosition = _loc15_;
         TimeTravelCorridorControl.getInstance().m_curPointState = _loc10_;
         var _loc20_:int = param1.readShort();
         TimeTravelCorridorControl.getInstance().m_buffFromEvent = _loc20_;
         var _loc25_:int = param1.readShort();
         if(_loc25_)
         {
            _loc3_ = param1.readShort();
            _loc26_ = param1.readShort();
            _loc28_ = param1.readShort();
            _loc4_ = [_loc3_,_loc26_,_loc28_];
         }
         var _loc14_:int = param1.readShort();
         TimeTravelCorridorControl.getInstance().m_eventList = _loc2_;
         TimeTravelCorridorControl.getInstance().m_soulList = _loc5_;
         TimeTravelCorridorControl.getInstance().m_buffList = _loc8_;
         TimeTravelCorridorControl.getInstance().m_alertList = _loc4_;
         TimeTravelCorridorControl.getInstance().m_finishPass = _loc14_;
         TimeTravelCorridorControl.getInstance().updatePanel();
      }
      
      private static function onReceiverAutumnHarvestFruitTaskReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               prompt("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "taskId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveAutumnHarvestFruitTaskReward");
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
      
      private static function onReceiverAutumnHarvestFruitExchData(param1:ByteArray) : void
      {
         var _loc13_:int = 0;
         var _loc25_:int = 0;
         var _loc15_:int = 0;
         var _loc23_:int = 0;
         var _loc16_:int = 0;
         var _loc10_:int = 0;
         var _loc14_:int = 0;
         var _loc3_:int = 0;
         var _loc21_:int = 0;
         var _loc24_:int = 0;
         var _loc19_:int = 0;
         _loc3_ = 0;
         _loc21_ = 0;
         var _loc17_:Array = [];
         var _loc5_:Array = [];
         var _loc11_:Array = [];
         var _loc26_:Array = [];
         var _loc8_:int = param1.readInt();
         _loc13_ = 0;
         while(_loc13_ < _loc8_)
         {
            _loc25_ = param1.readInt();
            _loc15_ = param1.readInt();
            _loc17_.push([_loc25_,_loc15_]);
            _loc13_++;
         }
         var _loc7_:int = param1.readInt();
         _loc23_ = 0;
         while(_loc23_ < _loc7_)
         {
            _loc16_ = param1.readInt();
            _loc10_ = param1.readInt();
            _loc5_.push([_loc16_,_loc10_]);
            _loc23_++;
         }
         ThirteenHoursControl.getInstance().m_materialArr = _loc5_;
         var _loc20_:int = param1.readInt();
         var _loc12_:int = param1.readShort();
         var _loc2_:int = param1.readShort();
         var _loc4_:int = param1.readShort();
         var _loc9_:int = param1.readInt();
         _loc14_ = 0;
         while(_loc14_ < _loc9_)
         {
            _loc3_ = param1.readInt();
            _loc21_ = param1.readInt();
            _loc11_.push([_loc3_,_loc21_]);
            _loc14_++;
         }
         var _loc6_:int = param1.readInt();
         _loc24_ = 0;
         while(_loc24_ < _loc6_)
         {
            _loc19_ = param1.readInt();
            _loc3_ = param1.readInt();
            _loc21_ = param1.readInt();
            _loc26_.push([_loc19_,_loc3_,_loc21_]);
            _loc24_++;
         }
         ThirteenHoursControl.getInstance().m_num = _loc15_;
         ThirteenHoursControl.getInstance().m_progressClock = _loc20_;
         ThirteenHoursControl.getInstance().m_signCount = _loc12_;
         ThirteenHoursControl.getInstance().m_signReward = _loc2_;
         ThirteenHoursControl.getInstance().m_canSignTodayAct = _loc4_;
         var _loc22_:int = param1.readShort();
         TimeTravelCorridorControl.getInstance().m_finishPass1 = _loc22_;
         var _loc18_:int = param1.readShort();
         ThirteenHoursControl.getInstance().isStory = _loc18_;
         ThirteenHoursControl.getInstance().m_clockList = _loc11_;
         ThirteenHoursControl.getInstance().m_taskList = _loc26_;
         ThirteenHoursControl.getInstance().m_exchangeList = _loc17_;
         ThirteenHoursControl.getInstance().update();
         ZhenZhangLiaoControl.getInstance().updatePanel();
         ZhenZhangLiaoControl.getInstance().updateTaskPanel();
      }
      
      private static function onReceiverAutumnHarvestFruitExch(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc5_:int;
         switch(_loc5_ = param1.readShort())
         {
            case 0:
               prompt("兑换成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ExchangeId":_loc3_,
                  "Num":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveAutumnHarvestFruitExch");
               ThirteenHoursControl.getInstance().closeThirteenHoursExchangePanel();
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("兑换次数已达上限");
               break;
            case 3:
               prompt("道具不足");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
      
      private static function onReceiverAutumnHarvestFruit(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("驰援成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "toyalProgress":_loc3_,
                  "costNum":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveAutumnHarvestFruit");
               ThirteenHoursControl.getInstance().updateFixPanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("道具不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("进度已满");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
      
      private static function onReceiverAutumnHarvestFruitReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "reward":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveAutumnHarvestFruitReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("配置不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("当前进度未达到");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已兑换");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function onReceiverSign(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "rewardState":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveThirteenHoursSignReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("点亮次数不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("奖励已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("今日已完成点亮");
               break;
            case 10:
               PromptControl.getInstance().autoDestroyText("成功点亮，获得火铃*1");
         }
      }
      
      private static function onReceiverBottleData(param1:ByteArray) : void
      {
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc11_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         DrigBottleControl.getInstance();
         var _loc5_:int = param1.readInt();
         var _loc2_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < _loc5_)
         {
            _loc3_ = param1.readShort();
            _loc11_ = param1.readShort();
            _loc7_ = param1.readShort();
            _loc6_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc10_ = param1.readInt();
            _loc2_.push([_loc3_,_loc11_,_loc7_,_loc6_,_loc4_,_loc10_]);
            _loc9_++;
         }
         AdventureMapContorl.getInstance().m_data = [];
         _loc8_ = 0;
         while(_loc8_ < _loc2_.length)
         {
            if(_loc2_[_loc8_][0] == 1)
            {
               AdventureMapContorl.getInstance().m_data.push(_loc2_[_loc8_]);
               AdventureMapContorl.getInstance().updateBottle();
            }
            if(_loc2_[_loc8_][0] == 2 || _loc2_[_loc8_][0] == 3 || _loc2_[_loc8_][0] == 4)
            {
               if(_loc2_[_loc8_][0] == 2)
               {
                  switch(_loc2_[_loc8_][1])
                  {
                     case 1:
                        PlayerKingdomControl.getInstance().state1 = _loc2_[_loc8_][2];
                        PlayerKingdomControl.getInstance().m_stateData1 = _loc2_[_loc8_];
                        break;
                     case 2:
                        PlayerKingdomControl.getInstance().state2 = _loc2_[_loc8_][2];
                        PlayerKingdomControl.getInstance().m_stateData2 = _loc2_[_loc8_];
                        break;
                     case 3:
                        PlayerKingdomControl.getInstance().state3 = _loc2_[_loc8_][2];
                        PlayerKingdomControl.getInstance().m_stateData3 = _loc2_[_loc8_];
                        break;
                     case 4:
                        PlayerKingdomControl.getInstance().state4 = _loc2_[_loc8_][2];
                        PlayerKingdomControl.getInstance().m_stateData4 = _loc2_[_loc8_];
                        break;
                     case 5:
                        PlayerKingdomControl.getInstance().state5 = _loc2_[_loc8_][2];
                        PlayerKingdomControl.getInstance().m_stateData5 = _loc2_[_loc8_];
                  }
               }
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("DRIG_BOTTLE",_loc2_[_loc8_]));
            }
            if(_loc2_[_loc8_][0] == 5)
            {
               PracticeTowerControl.getInstance().updateBottle(_loc2_[_loc8_]);
            }
            if(_loc2_[_loc8_][0] == 6)
            {
               FashionRoomControl.getInstance().updateBottle(_loc2_[_loc8_]);
            }
            _loc8_++;
         }
      }
      
      private static function onReceiverBottleReward(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Array = null;
         var _loc6_:int = param1.readShort();
         var _loc3_:int = param1.readShort();
         var _loc7_:int = param1.readShort();
         switch(_loc6_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               DrigBottleControl.getInstance().closePanel();
               _loc4_ = param1.readInt();
               _loc5_ = param1.readInt();
               if(_loc3_ == 2)
               {
                  KingdomModule.getInstance().updateBottle();
               }
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "map":_loc3_,
                  "position":_loc7_,
                  "itemId":_loc4_,
                  "itemNums":_loc5_
               });
               ReportLogUtils.send(_loc2_,"receiveDirftBottom");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("该位置没有奖励");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("奖励已领取");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
   }
}

