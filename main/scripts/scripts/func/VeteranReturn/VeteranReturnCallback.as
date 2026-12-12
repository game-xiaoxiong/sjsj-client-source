package func.VeteranReturn
{
   import cfg.Global;
   import data.GameData;
   import data.ServerList;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import func.GeneralRanking.GeneralRankingControl;
   import func.VeteranReturn.Vnew.VeteranReturnNewControl;
   import func.specialReward.SpecialRewardControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class VeteranReturnCallback
   {
      
      public static var isflag:int;
      
      public static var isReturn:int = -1;
      
      public static var chivalrous:int;
      
      public static var nowDaychi:int;
      
      public function VeteranReturnCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8848,receiveVeteranReturnDataValue);
         Gateway.register(9179,receiveVeteranReturnData);
         Gateway.register(9181,receiveOnceReward);
         Gateway.register(9183,receiveSoulReward);
         Gateway.register(9185,receiveTaskReward);
         Gateway.register(9411,receiveSignReward);
         Gateway.register(9413,receiveFuLiReward);
         Gateway.register(9415,receiveJiJingReward);
      }
      
      private static function receiveVeteranReturnDataValue(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         nowDaychi = _loc2_;
         chivalrous = _loc3_;
         GeneralRankingControl.getInstance().upTwodate();
      }
      
      private static function receiveVeteranReturnData(param1:ByteArray) : void
      {
         var _loc17_:int = 0;
         var _loc16_:int = 0;
         var _loc19_:int = 0;
         var _loc24_:int = 0;
         var _loc20_:int = 0;
         var _loc25_:int = 0;
         var _loc26_:int = 0;
         var _loc23_:int = 0;
         var _loc3_:int = 0;
         var _loc13_:int = 0;
         var _loc21_:int = 0;
         var _loc2_:int = 0;
         var _loc22_:int = 0;
         _loc13_ = 0;
         var _loc27_:int = param1.readShort();
         var _loc28_:int = param1.readShort();
         var _loc30_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc29_:int = param1.readShort();
         VeteranReturnNewControl.getInstance().m_currentSignDay = _loc30_;
         VeteranReturnNewControl.getInstance().m_leftTime = _loc4_;
         VeteranReturnNewControl.getInstance().m_jiDian = _loc6_;
         VeteranReturnNewControl.getInstance().m_isBuyJiJing = _loc29_;
         var _loc9_:int = param1.readInt();
         var _loc18_:Array = [];
         _loc17_ = 0;
         while(_loc17_ < _loc9_)
         {
            _loc16_ = param1.readShort();
            _loc18_[_loc17_] = _loc16_;
            _loc17_++;
         }
         VeteranReturnNewControl.getInstance().m_receiveSignArr = _loc18_;
         var _loc10_:int = param1.readInt();
         var _loc14_:Array = [];
         _loc19_ = 0;
         while(_loc19_ < _loc10_)
         {
            _loc24_ = param1.readShort();
            _loc14_[_loc19_] = _loc24_;
            _loc19_++;
         }
         VeteranReturnNewControl.getInstance().m_receiveFuLiArr = _loc14_;
         var _loc7_:int = param1.readInt();
         var _loc5_:Array = [];
         _loc20_ = 0;
         while(_loc20_ < _loc7_)
         {
            _loc25_ = param1.readShort();
            _loc5_[_loc20_] = _loc25_;
            _loc20_++;
         }
         VeteranReturnNewControl.getInstance().m_receiveJJArr = _loc5_;
         var _loc11_:int = param1.readInt();
         var _loc8_:Array = [];
         _loc26_ = 0;
         while(_loc26_ < _loc11_)
         {
            _loc23_ = param1.readInt();
            _loc3_ = param1.readInt();
            _loc13_ = param1.readShort();
            _loc8_.push([_loc23_,_loc3_,_loc13_]);
            _loc26_++;
         }
         VeteranReturnNewControl.getInstance().m_receiveDayTaskArr = _loc8_;
         var _loc15_:Array = [];
         var _loc12_:int = param1.readInt();
         _loc21_ = 0;
         while(_loc21_ < _loc12_)
         {
            _loc2_ = param1.readInt();
            _loc22_ = param1.readInt();
            _loc13_ = param1.readShort();
            _loc15_.push([_loc2_,_loc22_,_loc13_]);
            _loc21_++;
         }
         VeteranReturnNewControl.getInstance().m_receiveYCArr = _loc15_;
         if(_loc27_ == 1)
         {
            TopButtonControl.getInstance().addDynamicBtn(85);
            if(_loc28_ == 1)
            {
               VeteranReturnControl.getInstance().openRewardPanel();
            }
            else
            {
               VeteranReturnNewControl.getInstance().updatePanel();
            }
         }
         else
         {
            TopButtonControl.getInstance().removeDynamicButton(85);
            SpecialRewardControl.getInstance().updateCount(111,0);
            TopButtonControl.getInstance().showVeteranReturnRoundEffect(false);
         }
         Global.g_LocalEvents.dispatchEvent(new LocalEvent("player_veteran_return_change"));
      }
      
      private static function receiveOnceReward(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         var _loc4_:int;
         switch(_loc4_ = param1.readShort())
         {
            case 0:
            case 3:
               _loc3_ = 0;
               if(_loc4_ == 3)
               {
                  _loc3_ = 1;
                  PromptControl.getInstance().autoDestroyText("背包已满，奖励已发送到邮箱");
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("领取奖励成功");
               }
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "bagFull":_loc3_
               });
               ReportLogUtils.send(_loc2_,"VeteranOnceReward");
               VeteranReturnControl.getInstance().closeRewardPanel();
               VeteranReturnNewControl.getInstance().openPanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("不是回归玩家");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经领过奖励");
               VeteranReturnControl.getInstance().closeRewardPanel();
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
      
      private static function receiveSoulReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readInt())
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取武魂成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "soulId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"VeteranSoulReward");
               VeteranReturnControl.getInstance().getSoulRewardSuccess();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("不是回归玩家");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经领过奖励");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
      
      private static function receiveTaskReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int;
         switch(_loc4_ = param1.readInt())
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "taskId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"VeteranReturnTaskReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("未完成");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经领过奖励");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("背包已满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
      
      private static function receiveSignReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "SignRewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"VeteranReturnTaskReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未签到");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("不是回归玩家");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
      
      private static function receiveFuLiReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "FuLiRewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"VeteranReturnTaskReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("绩点不达标");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("不是回归玩家");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
      
      private static function receiveJiJingReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "JiJingTaskId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"VeteranReturnTaskReward");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("绩点不达标");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("不是回归玩家");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("未购买回归基金");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("领取失败" + _loc4_);
         }
      }
   }
}

