package newFunc.newPlayerSave
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.fireWork.FireWorkControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class NewPlayerSaveCallback
   {
      
      public function NewPlayerSaveCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1585,receiveAllData);
         Gateway.register(1623,receiveReward);
         Gateway.register(1625,receiveLottery);
         Gateway.register(1627,receiveLvReward);
         Gateway.register(1629,receiveTaskReward);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc47_:int = 0;
         var _loc41_:int = 0;
         var _loc29_:int = 0;
         var _loc48_:int = 0;
         var _loc38_:int = 0;
         var _loc28_:int = 0;
         var _loc53_:int = 0;
         var _loc36_:int = 0;
         var _loc27_:int = 0;
         var _loc52_:int = 0;
         var _loc54_:int = 0;
         var _loc31_:int = 0;
         var _loc26_:int = 0;
         var _loc49_:int = 0;
         var _loc34_:int = 0;
         var _loc30_:int = 0;
         _loc34_ = 0;
         var _loc32_:int = 0;
         _loc34_ = 0;
         var _loc33_:int = 0;
         _loc34_ = 0;
         var _loc35_:int = 0;
         _loc34_ = 0;
         var _loc44_:Array = [];
         var _loc17_:Array = [];
         var _loc43_:Array = [];
         var _loc25_:Array = [];
         var _loc24_:Array = [];
         var _loc2_:Array = [];
         var _loc40_:Array = [];
         var _loc39_:Array = [];
         var _loc21_:Array = [];
         var _loc6_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc23_:int = param1.readInt();
         var _loc50_:int = param1.readInt();
         var _loc46_:int = param1.readInt();
         var _loc16_:int = param1.readInt();
         var _loc18_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         _loc47_ = 0;
         while(_loc47_ < _loc8_)
         {
            _loc41_ = param1.readInt();
            _loc29_ = param1.readInt();
            _loc44_[_loc41_] = _loc29_;
            _loc47_++;
         }
         var _loc5_:int = param1.readInt();
         _loc48_ = 0;
         while(_loc48_ < _loc5_)
         {
            _loc38_ = param1.readInt();
            _loc28_ = param1.readInt();
            _loc17_[_loc38_] = _loc28_;
            _loc48_++;
         }
         var _loc7_:int = param1.readInt();
         _loc53_ = 0;
         while(_loc53_ < _loc7_)
         {
            _loc36_ = param1.readInt();
            _loc27_ = param1.readInt();
            _loc43_[_loc36_] = _loc27_;
            _loc53_++;
         }
         var _loc51_:int = param1.readInt();
         var _loc19_:int = param1.readInt();
         var _loc45_:int = param1.readShort();
         var _loc13_:int = param1.readInt();
         var _loc20_:int = param1.readInt();
         var _loc42_:int = param1.readShort();
         var _loc22_:int = param1.readShort();
         var _loc3_:int = param1.readShort();
         var _loc37_:int = param1.readInt();
         NewPlayerSaveControl.getInstance().m_exp = _loc51_;
         NewPlayerSaveControl.getInstance().m_lv = _loc19_;
         NewPlayerSaveControl.getInstance().m_isBuy = _loc45_;
         NewPlayerSaveControl.getInstance().m_lotteryMaterialCount = _loc13_;
         NewPlayerSaveControl.getInstance().m_totalLotteryCount = _loc20_;
         NewPlayerSaveControl.getInstance().m_stone1State = _loc42_;
         NewPlayerSaveControl.getInstance().m_stone2State = _loc22_;
         NewPlayerSaveControl.getInstance().m_stone3State = _loc3_;
         NewPlayerSaveControl.getInstance().m_progressCount = _loc37_;
         var _loc11_:int = param1.readInt();
         _loc52_ = 0;
         while(_loc52_ < _loc11_)
         {
            _loc54_ = param1.readInt();
            _loc31_ = param1.readInt();
            _loc26_ = param1.readShort();
            _loc25_.push([_loc54_,_loc31_,_loc26_]);
            _loc52_++;
         }
         var _loc12_:int = param1.readInt();
         _loc49_ = 0;
         while(_loc49_ < _loc12_)
         {
            _loc34_ = param1.readInt();
            _loc24_.push(_loc34_);
            _loc49_++;
         }
         var _loc9_:int = param1.readInt();
         _loc30_ = 0;
         while(_loc30_ < _loc9_)
         {
            _loc34_ = param1.readInt();
            _loc2_.push(_loc34_);
            _loc30_++;
         }
         var _loc10_:int = param1.readInt();
         _loc32_ = 0;
         while(_loc32_ < _loc10_)
         {
            _loc34_ = param1.readInt();
            _loc40_.push(_loc34_);
            _loc32_++;
         }
         var _loc14_:int = param1.readInt();
         _loc33_ = 0;
         while(_loc33_ < _loc14_)
         {
            _loc34_ = param1.readInt();
            _loc39_.push(_loc34_);
            _loc33_++;
         }
         var _loc15_:int = param1.readInt();
         _loc35_ = 0;
         while(_loc35_ < _loc15_)
         {
            _loc34_ = param1.readInt();
            _loc21_.push(_loc34_);
            _loc35_++;
         }
         if(_loc23_ == 1)
         {
            TopButtonControl.getInstance().addDynamicBtn(82);
            NewPlayerSaveControl.getInstance().receiveData(_loc6_,_loc4_,_loc50_,_loc46_,_loc16_,_loc23_,_loc18_);
            NewPlayerSaveControl.getInstance().loginList = _loc44_;
            NewPlayerSaveControl.getInstance().signList = _loc17_;
            NewPlayerSaveControl.getInstance().chargeList = _loc43_;
            NewPlayerSaveControl.getInstance().taskArr = _loc25_;
            NewPlayerSaveControl.getInstance().proRewardArr = _loc24_;
            NewPlayerSaveControl.getInstance().taoYuanArr = _loc2_;
            NewPlayerSaveControl.getInstance().lotteryArr = _loc40_;
            NewPlayerSaveControl.getInstance().lv1Arr = _loc39_;
            NewPlayerSaveControl.getInstance().lv2Arr = _loc21_;
            NewPlayerSaveControl.getInstance().m_deltaTime = 0;
            NewPlayerSaveControl.getInstance().updateNewPlayerSaveReadRedot();
            NewPlayerSaveControl.getInstance().update();
         }
         else
         {
            TopButtonControl.getInstance().removeDynamicButton(82);
         }
      }
      
      private static function receiveReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               prompt("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "rewardType":_loc3_,
                  "cond":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveNewPlayerSave2");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 3:
               prompt("已领取");
               break;
            case 4:
               prompt("背包满");
               break;
            case 5:
               prompt("不是新手玩家");
               break;
            case 21:
               prompt("未签到");
               break;
            case 22:
               prompt("在线时间不足");
               break;
            case 23:
               prompt("完成任务数不足");
               break;
            case 24:
               prompt("征程等级不够");
               break;
            case 25:
               prompt("抽奖次数不足");
               break;
            case 26:
               prompt("累充元宝不足");
         }
      }
      
      private static function receiveLottery(param1:ByteArray) : void
      {
         var _loc8_:String = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         NewPlayerSaveControl.getInstance().lotteryResultList = [];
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
               ReportLogUtils.send(_loc3_,"receiveNewPlayerSave");
               NewPlayerSaveControl.getInstance().lotteryResultList = _loc2_;
               FireWorkControl.getInstance().lotteryAnimation();
               break;
            case 1:
               prompt("不是新手玩家");
               break;
            case 2:
               prompt("传入值错误");
               break;
            case 3:
               prompt("星魂秘钥不足");
               break;
            case 4:
               prompt("背包满");
         }
      }
      
      private static function receiveLvReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               prompt("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "lvType":_loc3_,
                  "lv":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveNewPlayerSave2");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("征程等级不足");
               break;
            case 3:
               prompt("已领取");
               break;
            case 4:
               prompt("背包满");
               break;
            case 5:
               prompt("筑梦远航未开启");
               break;
            case 6:
               prompt("不是新手玩家");
         }
      }
      
      private static function receiveTaskReward(param1:ByteArray) : void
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
                  "taskRewardSn":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveNewPlayerSave2");
               break;
            case 1:
               prompt("不是新手玩家");
               break;
            case 2:
               prompt("配置不存在");
               break;
            case 3:
               prompt("已领取");
               break;
            case 4:
               prompt("未完成");
               break;
            case 5:
               prompt("背包满");
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

