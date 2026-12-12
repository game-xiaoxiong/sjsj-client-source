package newFunc.iceCreamParty
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.theRevenant.TheRevenantControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class IceCreamPartyCallback
   {
      
      public function IceCreamPartyCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(8931,receiveMonopolyData);
         Gateway.register(8933,receiveThrowMonopolyReward);
         Gateway.register(9465,receiveMonopolyProReward);
         Gateway.register(9467,receiveMonopolyExch);
         Gateway.register(9469,receiveMonopolySkip);
      }
      
      private static function receiveMonopolyData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc13_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:Array = [];
         var _loc5_:Array = [];
         var _loc10_:int = param1.readShort();
         var _loc8_:int = param1.readShort();
         var _loc9_:int = param1.readInt();
         var _loc15_:int = param1.readInt();
         var _loc14_:int = param1.readInt();
         IceCreamPartyControl.getInstance().m_isSkip = _loc10_;
         IceCreamPartyControl.getInstance().gridIndex = _loc8_;
         IceCreamPartyControl.getInstance().m_touziNum = _loc9_;
         IceCreamPartyControl.getInstance().m_cakeNum = _loc15_;
         IceCreamPartyControl.getInstance().m_totalCount = _loc14_;
         var _loc12_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc12_)
         {
            _loc13_ = param1.readShort();
            _loc7_.push(_loc13_);
            _loc4_++;
         }
         IceCreamPartyControl.getInstance().m_proList = _loc7_;
         var _loc11_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc11_)
         {
            _loc2_ = param1.readInt();
            _loc3_ = param1.readInt();
            _loc5_.push([_loc2_,_loc3_]);
            _loc6_++;
         }
         IceCreamPartyControl.getInstance().m_exchangeList = _loc5_;
         TheRevenantControl.getInstance().updateShop(_loc15_);
         IceCreamPartyControl.getInstance().update();
      }
      
      private static function receiveThrowMonopolyReward(param1:ByteArray) : void
      {
         var _loc21_:Array = null;
         var _loc19_:Array = null;
         var _loc10_:String = null;
         var _loc11_:int = 0;
         var _loc18_:int = 0;
         var _loc22_:int = 0;
         var _loc16_:int = 0;
         var _loc25_:int = 0;
         var _loc3_:int = 0;
         var _loc26_:int = 0;
         var _loc2_:int = 0;
         var _loc12_:int = 0;
         var _loc4_:int = 0;
         var _loc14_:String = null;
         var _loc23_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc20_:int = 0;
         var _loc13_:int = 0;
         var _loc24_:int = 0;
         var _loc15_:Array = null;
         var _loc7_:int = param1.readShort();
         var _loc17_:int = param1.readShort();
         switch(_loc7_)
         {
            case 0:
               _loc21_ = [];
               _loc19_ = [];
               _loc11_ = param1.readInt();
               _loc18_ = 0;
               while(_loc18_ < _loc11_)
               {
                  _loc22_ = param1.readShort();
                  _loc16_ = param1.readShort();
                  _loc25_ = param1.readShort();
                  _loc3_ = param1.readShort();
                  _loc26_ = param1.readShort();
                  _loc2_ = param1.readShort();
                  _loc12_ = param1.readInt();
                  _loc4_ = param1.readInt();
                  _loc14_ = "";
                  if(_loc2_ < 0)
                  {
                     _loc14_ = "后退" + _loc2_ + "步数";
                  }
                  else
                  {
                     _loc14_ = "前进" + _loc2_ + "步数";
                  }
                  trace(_loc18_ + " 骰子点数:" + _loc22_ + " 开始格子:" + _loc16_ + " 目标格子:" + _loc25_ + " 移动步数:" + _loc3_ + " 事件:" + _loc26_ + " (" + _loc14_ + ")");
                  _loc21_.push([_loc22_,_loc16_,_loc25_,_loc3_,_loc26_,_loc2_,_loc12_,_loc4_]);
                  _loc10_ = _loc10_ + _loc12_ + ":" + _loc4_ + ",";
                  _loc18_++;
               }
               IceCreamPartyControl.getInstance().m_dictList = _loc21_;
               _loc23_ = param1.readShort();
               _loc8_ = param1.readShort();
               IceCreamPartyControl.getInstance().gridIndex = _loc8_;
               _loc5_ = param1.readInt();
               IceCreamPartyControl.getInstance().m_touziNum = _loc5_;
               _loc6_ = param1.readInt();
               IceCreamPartyControl.getInstance().m_totalCount = _loc6_;
               _loc9_ = param1.readInt();
               _loc20_ = 0;
               while(_loc20_ < _loc9_)
               {
                  _loc13_ = param1.readInt();
                  _loc24_ = param1.readInt();
                  _loc19_.push([_loc13_,_loc24_]);
                  _loc20_++;
               }
               IceCreamPartyControl.getInstance().lotteryResultList = _loc19_;
               IceCreamPartyControl.getInstance().updatePoint();
               _loc15_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "lotteryReward":_loc10_
               });
               ReportLogUtils.send(_loc15_,"iceCreamPartyLottery");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("骰子数量不足");
               IceCreamPartyControl.getInstance().abortThrow();
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("背包已满");
               IceCreamPartyControl.getInstance().abortThrow();
               break;
            default:
               PromptControl.getInstance().autoDestroyText("失败" + _loc7_);
               IceCreamPartyControl.getInstance().abortThrow();
         }
      }
      
      private static function receiveMonopolyProReward(param1:ByteArray) : void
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
                  "proId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"iceCreamPartyDetail");
               PromptControl.getInstance().autoDestroyText("领取成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("奖励不存在");
               break;
            case 2:
               PromptControl.getInstance().autoDestroyText("未达到领取条件");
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
      
      private static function receiveMonopolyExch(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ExchId":_loc3_,
                  "ExchNum":_loc4_
               });
               ReportLogUtils.send(_loc2_,"iceCreamPartyDetail");
               PromptControl.getInstance().autoDestroyText("兑换成功");
               break;
            case 1:
               PromptControl.getInstance().autoDestroyText("没有该兑换");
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
      
      private static function receiveMonopolySkip(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         switch(_loc3_)
         {
            case 0:
               IceCreamPartyControl.getInstance().m_isSkip = _loc2_;
               IceCreamPartyControl.getInstance().update();
         }
      }
   }
}

