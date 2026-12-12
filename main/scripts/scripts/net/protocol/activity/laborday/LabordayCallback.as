package net.protocol.activity.laborday
{
   import cfg.Global;
   import control.AchieveRewardControl;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.childrenplay.ChlidrenplayController;
   import func.dragonVally.DragonVallyModule;
   import func.dragonVally.ui.dragonValley.dragonMedal.MedalControl;
   import func.specialReward.SpecialRewardControl;
   import func.sportGameThird.SportGameThirdControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.ByteArrayUtilsForRead;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class LabordayCallback
   {
      
      public function LabordayCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8774,onReceiveBadgeInfo);
         Gateway.register(8776,onCondRewardRes);
         Gateway.register(8778,onReceiveNumReward);
         Gateway.register(8780,onLotteryRes);
         Gateway.register(30623,onQiYuan);
         Gateway.register(30615,onDatas);
         Gateway.register(30617,onExchangeRes);
         Gateway.register(30619,onTaskReward);
         Gateway.register(30621,onProgressReward);
      }
      
      private static function onReceiveBadgeInfo(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc13_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Boolean = false;
         var _loc10_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:int = 0;
         var _loc12_:MedalControl = MedalControl.getInstance();
         _loc12_.condition_finished_count = ByteArrayUtilsForRead.readUnsignedInt(param1);
         _loc12_.orbment_badge_count = ByteArrayUtilsForRead.readUnsignedInt(param1);
         _loc12_.dailyConsume = ByteArrayUtilsForRead.readUnsignedInt(param1);
         _loc12_.weekyCharge = ByteArrayUtilsForRead.readUnsignedInt(param1);
         _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
         while(_loc8_-- > 0)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            _loc13_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            if(_loc12_.changeTotalDataStatus(_loc3_,_loc13_))
            {
               _loc6_ = true;
            }
         }
         _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc11_ = 0;
         while(_loc8_-- > 0)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc4_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
            if(_loc12_.changeSingleDataStatus(_loc3_,_loc4_))
            {
               _loc11_++;
               _loc6_ = true;
            }
         }
         _loc8_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc11_ = 0;
         var _loc7_:Array = [];
         while(_loc8_-- > 0)
         {
            _loc3_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc2_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            if(_loc12_.changeTotalDataStatus2(_loc3_,_loc2_))
            {
               _loc11_++;
               _loc6_ = true;
            }
         }
         _loc12_.saveCanRewardCount = _loc11_;
         _loc12_.refresh(1);
         SportGameThirdControl.getInstance().updatePanel(6);
      }
      
      private static function onCondRewardRes(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc4_:int;
         switch(_loc4_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1)))
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "RewardId2":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveLaborday");
               SportGameThirdControl.getInstance().updatePanel(6);
               break;
            case 1:
               PromptControl.getInstance().debugText("奖励在服务端配置中不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经领取过了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("条件未完成");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败");
         }
      }
      
      private static function onReceiveNumReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc4_:int;
         switch(_loc4_ = int(ByteArrayUtilsForRead.readUnsignedShort(param1)))
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "RewardId1":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveLaborday");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("完成条件的次数不够");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经领取过了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败");
         }
      }
      
      private static function onLotteryRes(param1:ByteArray) : void
      {
         var _loc5_:String = null;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         var _loc10_:PropBaseData = null;
         var _loc2_:Array = null;
         MedalControl.getInstance().m_lotteryArrTen = [];
         var _loc3_:Array = [];
         var _loc11_:Array = [];
         var _loc12_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         var _loc6_:int = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
         _loc7_ = 0;
         while(_loc7_ < _loc6_)
         {
            _loc9_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc8_ = int(ByteArrayUtilsForRead.readUnsignedInt(param1));
            _loc5_ = _loc5_ + _loc9_ + "x" + _loc8_ + ",";
            _loc10_ = GameData.g_propList.getProp(_loc9_);
            if(_loc10_)
            {
               _loc10_.curHeapNum = _loc8_;
               _loc11_.push(_loc10_);
            }
            _loc3_.push([_loc9_,_loc8_]);
            _loc7_++;
         }
         MedalControl.getInstance().m_lotteryArrTen = _loc11_;
         switch(_loc12_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("抽取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "LotteryId":_loc5_
               });
               ReportLogUtils.send(_loc2_,"receiveLaborday");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("任性徽章不够");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("数据错误请重试");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败");
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("LOTTERY_RESPONSE",_loc4_ - 1));
         if(_loc11_.length > 1)
         {
            AchieveRewardControl.getInstance().openInfoPanel(_loc11_);
         }
      }
      
      private static function onQiYuan(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("祈愿成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "LotteryId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveManWangCityLottery");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("傩面具数量不够");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("很遗憾，没能中奖");
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("LOTTERY_RESPONSE",_loc3_ - 1));
         DragonVallyModule.getInstance().updateManWangPanel();
      }
      
      private static function onDatas(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         var _loc13_:int = 0;
         var _loc6_:int = 0;
         _loc3_ = 0;
         var _loc4_:int = 0;
         var _loc14_:int = 0;
         var _loc2_:int = 0;
         var _loc10_:int = 0;
         MedalControl.getInstance().baseList = [];
         DragonVallyModule.getInstance().m_exchangeArr = [];
         DragonVallyModule.getInstance().m_resArr = [];
         var _loc12_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc10_ = int(ByteArrayUtilsForRead.readInt(param1));
         _loc3_ = 0;
         while(_loc3_ < _loc10_)
         {
            MedalControl.getInstance().baseList.push([ByteArrayUtilsForRead.readInt(param1),ByteArrayUtilsForRead.readInt(param1),ByteArrayUtilsForRead.readInt(param1)]);
            _loc3_++;
         }
         var _loc15_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc8_:Array = MedalControl.getInstance().baseList;
         var _loc11_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc3_ = 0;
         while(_loc3_ < _loc11_)
         {
            _loc13_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc6_ = int(ByteArrayUtilsForRead.readInt(param1));
            DragonVallyModule.getInstance().m_exchangeArr[_loc13_] = _loc6_;
            _loc3_++;
         }
         var _loc7_:Array = DragonVallyModule.getInstance().m_exchangeArr;
         var _loc9_:int = int(ByteArrayUtilsForRead.readInt(param1));
         _loc3_ = 0;
         while(_loc3_ < _loc9_)
         {
            _loc4_ = int(ByteArrayUtilsForRead.readInt(param1));
            _loc14_ = int(ByteArrayUtilsForRead.readInt(param1));
            DragonVallyModule.getInstance().m_resArr[_loc4_] = _loc14_;
            _loc3_++;
         }
         var _loc5_:Array = DragonVallyModule.getInstance().m_resArr;
         MedalControl.getInstance().lotteryNum = _loc5_[30255];
         MedalControl.getInstance().beibiNum = _loc5_[30256];
         MedalControl.getInstance().m_progress = _loc12_;
         ChlidrenplayController.instance.onUpdatePanle();
         if(_loc5_[30255] >= 3 || _loc15_ > 0)
         {
            ChlidrenplayController.instance.onUpdateRedPoint(true);
         }
         else
         {
            ChlidrenplayController.instance.onUpdateRedPoint(false);
         }
         _loc2_ = Math.floor(_loc5_[30255] / 3);
         _loc10_ = _loc2_ + _loc15_;
         SpecialRewardControl.getInstance().updateCount(104,_loc10_);
      }
      
      private static function onExchangeRes(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc5_:int;
         switch(_loc5_ = int(ByteArrayUtilsForRead.readShort(param1)))
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("兑换成功");
               DragonVallyModule.getInstance().updateManWangPanel();
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "itemId":_loc3_,
                  "itemNum":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveManWangCityLottery");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("数量错误");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("物品不存在");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("道具数量不足");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("兑换次数不足");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function onTaskReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int;
         switch(_loc4_ = int(ByteArrayUtilsForRead.readShort(param1)))
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "TaskId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveManWangCityLottery");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("任务错误");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("不是今天的任务");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已经领取过奖励了");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("未完成任务");
         }
      }
      
      private static function onProgressReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc4_:int;
         switch(_loc4_ = int(ByteArrayUtilsForRead.readShort(param1)))
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ProgressId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveManWangCityLottery");
               MedalControl.getInstance().m_progressReward = true;
               ChlidrenplayController.instance.onUpdatePanle();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("进度不满足要求");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("物品不存在");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已经领取过了");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
         }
      }
      
      private static function onSunceRewardRes(param1:ByteArray) : void
      {
         var _loc2_:int = int(ByteArrayUtilsForRead.readInt(param1));
         var _loc3_:int = int(ByteArrayUtilsForRead.readUnsignedShort(param1));
         switch(_loc3_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().debugText("奖励在服务端配置不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经领取过了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("任务未完成");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败");
         }
      }
   }
}

