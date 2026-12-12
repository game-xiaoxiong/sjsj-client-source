package func.changcheng
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class ChangChengCallback
   {
      
      public function ChangChengCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9309,receiveAllData);
         Gateway.register(9311,receiveOnlineReward);
         Gateway.register(9313,receiveDonate);
         Gateway.register(9315,receiveProgressReward);
         Gateway.register(9317,receiveLetter);
         Gateway.register(9478,onReceiveSignReward);
         Gateway.register(9480,onReceiveRetro);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc23_:int = 0;
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc11_:int = 0;
         var _loc2_:int = 0;
         var _loc17_:int = 0;
         var _loc10_:int = 0;
         var _loc4_:int = 0;
         var _loc14_:int = 0;
         var _loc19_:Array = [];
         var _loc22_:Array = [];
         var _loc6_:Array = [];
         var _loc8_:Array = [];
         var _loc24_:int = param1.readInt();
         var _loc20_:int = param1.readInt();
         var _loc21_:int = param1.readInt();
         var _loc16_:int = param1.readInt();
         var _loc15_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc15_)
         {
            _loc23_ = param1.readShort();
            _loc19_.push(_loc23_);
            _loc7_++;
         }
         var _loc12_:int = param1.readInt();
         _loc9_ = 0;
         while(_loc9_ < _loc12_)
         {
            _loc3_ = param1.readShort();
            _loc22_.push(_loc3_);
            _loc9_++;
         }
         _loc11_ = 0;
         while(_loc11_ < 3)
         {
            _loc2_ = param1.readShort();
            _loc17_ = param1.readShort();
            _loc10_ = param1.readInt();
            _loc6_[_loc11_] = [_loc2_,_loc17_,_loc10_];
            _loc11_++;
         }
         var _loc5_:int = param1.readShort();
         var _loc18_:int = param1.readShort();
         var _loc13_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc13_)
         {
            _loc14_ = param1.readShort();
            _loc8_.push(_loc14_);
            _loc4_++;
         }
         ChangChengControl.getInstance().m_onlineTime = _loc24_;
         ChangChengControl.getInstance().m_gongxunNum = _loc20_;
         ChangChengControl.getInstance().m_donatedNum = _loc21_;
         ChangChengControl.getInstance().m_progress = _loc16_;
         ChangChengControl.getInstance().m_onlineRewardList = _loc19_;
         ChangChengControl.getInstance().m_proRewardList = _loc22_;
         ChangChengControl.getInstance().m_birdInfoList = _loc6_;
         ChangChengControl.getInstance().m_signDay = _loc5_;
         ChangChengControl.getInstance().m_isCanBuQian = _loc18_;
         ChangChengControl.getInstance().m_signList = _loc8_;
         ChangChengControl.getInstance().m_deltaTime = 0;
         ChangChengControl.getInstance().updatePanel();
         ChangChengControl.getInstance().updateRedPoint();
      }
      
      private static function receiveOnlineReward(param1:ByteArray) : void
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
                  "onlineReward":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveChangCheng");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("在线时间不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("奖励已领取");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receiveDonate(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("绘制成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "donateValue":_loc4_,
                  "allProgress":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveChangCheng");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("数量不足");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
      
      private static function receiveProgressReward(param1:ByteArray) : void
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
                  "progressId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveChangCheng");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未达到条件");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("奖励已领取");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function receiveLetter(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
            case 10:
               if(_loc4_ == 1)
               {
                  PromptControl.getInstance().autoDestroyText("开始孵化");
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText("放飞成功");
                  ChangChengControl.getInstance().closeLetterPanel();
               }
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "type":_loc4_,
                  "position":_loc6_,
                  "quality":_loc2_
               });
               ReportLogUtils.send(_loc3_,"receiveChangCheng");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("已孵化");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未完成孵化");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("已完成放飞");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
      
      private static function onReceiveSignReward(param1:ByteArray) : void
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
                  "signDay":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveChangChengSignReward");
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
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function onReceiveRetro(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         switch(_loc4_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("补签成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "retroDay":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveChangChengSignRetro");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("无法补签");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("元宝不足");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc4_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

