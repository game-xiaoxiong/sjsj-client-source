package func.moonReunion
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import ui.topButton.TopButtonControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class MoonReunionCallback
   {
      
      public function MoonReunionCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9319,receiveAllData);
         Gateway.register(9321,receiveSignReward);
         Gateway.register(9323,receiveLaternReward);
         Gateway.register(9325,receiveAnswear);
         Gateway.register(9327,receiveExch);
         Gateway.register(9475,receiveOpen);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc20_:int = 0;
         var _loc31_:int = 0;
         _loc20_ = 0;
         var _loc2_:int = 0;
         var _loc29_:int = 0;
         var _loc5_:int = 0;
         _loc20_ = 0;
         var _loc14_:int = 0;
         var _loc21_:int = 0;
         var _loc16_:int = 0;
         var _loc23_:int = 0;
         var _loc22_:int = 0;
         var _loc19_:int = 0;
         var _loc12_:int = 0;
         var _loc26_:int = 0;
         var _loc15_:Array = [];
         var _loc30_:Array = [];
         var _loc17_:Array = [];
         var _loc6_:Array = [];
         var _loc18_:Array = [];
         var _loc3_:int = param1.readShort();
         var _loc27_:int = param1.readInt();
         var _loc28_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         _loc20_ = 0;
         while(_loc20_ < _loc9_)
         {
            _loc31_ = param1.readShort();
            _loc15_.push(_loc31_);
            _loc20_++;
         }
         _loc20_ = 0;
         while(_loc20_ < 4)
         {
            _loc2_ = param1.readShort();
            _loc29_ = param1.readShort();
            _loc5_ = param1.readInt();
            _loc30_[_loc20_] = [_loc2_,_loc29_,_loc5_];
            _loc20_++;
         }
         var _loc13_:int = param1.readInt();
         var _loc24_:int = param1.readShort();
         var _loc25_:int = param1.readShort();
         var _loc4_:int = param1.readShort();
         var _loc10_:int = param1.readInt();
         var _loc11_:int = param1.readShort();
         var _loc7_:int = param1.readInt();
         _loc20_ = 0;
         while(_loc20_ < _loc7_)
         {
            _loc14_ = param1.readInt();
            _loc21_ = param1.readInt();
            _loc17_.push([_loc14_,_loc21_]);
            _loc20_++;
         }
         var _loc8_:int = param1.readInt();
         _loc16_ = 0;
         while(_loc16_ < _loc8_)
         {
            _loc23_ = param1.readInt();
            _loc22_ = param1.readInt();
            _loc6_.push([_loc23_,_loc22_]);
            _loc16_++;
         }
         _loc19_ = 0;
         while(_loc19_ < 24)
         {
            _loc12_ = param1.readInt();
            _loc26_ = param1.readInt();
            _loc18_.push([_loc12_,_loc26_]);
            _loc19_++;
         }
         MoonReunionControl.getInstance().m_signCount = _loc3_;
         MoonReunionControl.getInstance().m_materialCount1 = _loc27_;
         MoonReunionControl.getInstance().m_materialCount2 = _loc28_;
         MoonReunionControl.getInstance().m_askId = _loc13_;
         MoonReunionControl.getInstance().m_answearState = _loc24_;
         MoonReunionControl.getInstance().m_judge = _loc25_;
         MoonReunionControl.getInstance().m_answearCount = _loc4_;
         MoonReunionControl.getInstance().m_endTime = _loc10_;
         MoonReunionControl.getInstance().m_giftBagState = _loc11_;
         MoonReunionControl.getInstance().m_signList = _loc15_;
         MoonReunionControl.getInstance().m_laternList = _loc30_;
         MoonReunionControl.getInstance().m_exchList = _loc17_;
         MoonReunionControl.getInstance().m_materialList = _loc6_;
         MoonReunionControl.getInstance().m_boxList = _loc18_;
         MoonReunionControl.getInstance().m_deltaTime = 0;
         MoonReunionControl.getInstance().updatePanel();
         MoonReunionControl.getInstance().updateRedPoint();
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
                  "signId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveMoonReunion");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未签到");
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
      
      private static function receiveLaternReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         _loc2_ = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("成功点灯");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ret":_loc5_,
                  "laternType":_loc3_,
                  "position":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveMoonReunion");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("火种不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("该位置灯笼已点亮");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("该位置灯笼未点亮");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("时间未到");
               break;
            case 5:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 6:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            case 10:
               PromptControl.getInstance().autoDestroyText("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ret":_loc5_,
                  "laternType":_loc3_,
                  "position":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveMoonReunion");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
      
      private static function receiveAnswear(param1:ByteArray) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = TopButtonControl.getInstance().getActitiyDataByActId(80);
               if(_loc4_ == 1)
               {
                  PromptControl.getInstance().autoDestroyText(_loc2_["Param1"]);
               }
               else
               {
                  PromptControl.getInstance().autoDestroyText(_loc2_["Param2"]);
               }
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "judge":(_loc4_ == 1 ? "对" : "错")
               });
               ReportLogUtils.send(_loc3_,"receiveMoonReunion");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("时间未到");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("今日答题已完成");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
      
      private static function receiveExch(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               PromptControl.getInstance().autoDestroyText("兑换成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "exchId":_loc3_,
                  "exchCount":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveMoonReunion");
               MoonReunionControl.getInstance().closeExchangePanel();
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("配置不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("兑换次数已达上限");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc5_);
         }
      }
      
      private static function receiveOpen(param1:ByteArray) : void
      {
         var _loc3_:Array = null;
         var _loc6_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         switch(_loc6_)
         {
            case 0:
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "_boxPos":_loc4_,
                  "boxId":_loc5_,
                  "boxCount":_loc2_
               });
               ReportLogUtils.send(_loc3_,"receiveMoonReunion");
               MoonReunionControl.getInstance().Animation(_loc4_);
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("资源不足");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("已经打开了");
               break;
            case 3:
               PromptControl.getInstance().autoDestroyText("配置错误");
               break;
            case 4:
               PromptControl.getInstance().autoDestroyText("背包满");
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc6_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

