package func.yunTai
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class YunTaiCallback
   {
      
      public function YunTaiCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9447,receiveAllData);
         Gateway.register(9449,receiveSelect);
         Gateway.register(9451,receiveLottery);
         Gateway.register(9453,receiveTaskReward);
         Gateway.register(9455,receiveProReward);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc20_:int = 0;
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc16_:int = 0;
         var _loc18_:int = 0;
         var _loc21_:int = 0;
         var _loc2_:int = 0;
         var _loc17_:int = 0;
         var _loc23_:int = param1.readInt();
         var _loc19_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc15_:int = param1.readInt();
         YunTaiControl.getInstance().m_totalProCount = _loc23_;
         YunTaiControl.getInstance().m_curProCount = _loc19_;
         YunTaiControl.getInstance().m_totalLotteryCount = _loc4_;
         YunTaiControl.getInstance().m_selectId = _loc15_;
         var _loc13_:int = param1.readInt();
         var _loc3_:Array = [];
         _loc5_ = 0;
         while(_loc5_ < _loc13_)
         {
            _loc20_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc3_.push([_loc20_,_loc8_]);
            _loc5_++;
         }
         YunTaiControl.getInstance().m_materialList = _loc3_;
         var _loc14_:int = param1.readInt();
         var _loc22_:Array = [];
         _loc7_ = 0;
         while(_loc7_ < _loc14_)
         {
            _loc6_ = param1.readShort();
            _loc22_[_loc7_] = _loc6_;
            _loc7_++;
         }
         YunTaiControl.getInstance().m_lotteryRewardList = _loc22_;
         var _loc11_:int = param1.readInt();
         var _loc24_:Array = [];
         _loc9_ = 0;
         while(_loc9_ < _loc11_)
         {
            _loc16_ = param1.readShort();
            _loc24_[_loc9_] = _loc16_;
            _loc9_++;
         }
         YunTaiControl.getInstance().m_proRewardList = _loc24_;
         var _loc12_:int = param1.readInt();
         var _loc10_:Array = [];
         _loc18_ = 0;
         while(_loc18_ < _loc12_)
         {
            _loc21_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc17_ = param1.readShort();
            _loc10_.push([_loc21_,_loc2_,_loc17_]);
            _loc18_++;
         }
         YunTaiControl.getInstance().m_taskRewardList = _loc10_;
         YunTaiControl.getInstance().update();
      }
      
      private static function receiveSelect(param1:ByteArray) : void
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
                  "selectBigRewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"PlatformCommander");
               YunTaiControl.getInstance().setSelectId(_loc3_);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("配置不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("该名将已完成征召");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receiveLottery(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc9_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc8_:Array = [];
         var _loc10_:String = "";
         _loc5_ = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc2_ = param1.readInt();
            _loc8_.push([_loc6_,_loc7_,_loc2_]);
            _loc10_ = _loc10_ + _loc6_ + ":" + _loc7_ + ",";
            _loc5_++;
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
                  "lottery":_loc10_
               });
               ReportLogUtils.send(_loc3_,"PlatformCommander");
               trace("长度[" + _loc4_ + "]:" + _loc10_);
               YunTaiControl.getInstance().lotteryResultList = _loc8_;
               YunTaiControl.getInstance().lotteryAnimation();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("传入值错误");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未选择名将");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc9_);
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
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "taskId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"PlatformCommander");
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("传入值错误");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("配置不存在");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已领取奖励");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("任务未完成");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receiveProReward(param1:ByteArray) : void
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
                  "progressId":_loc4_,
                  "turns":_loc3_,
                  "totalProCount":_loc6_
               });
               ReportLogUtils.send(_loc2_,"PlatformCommander");
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("征召次数不足");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已领取");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
   }
}

