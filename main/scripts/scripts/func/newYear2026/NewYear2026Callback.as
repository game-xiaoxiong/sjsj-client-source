package func.newYear2026
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class NewYear2026Callback
   {
      
      public function NewYear2026Callback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9395,onReceiveAllData);
         Gateway.register(9397,onReceiveGetReward);
         Gateway.register(9399,onReceiveRetroReward);
         Gateway.register(9401,onReceiveDrawLots);
         Gateway.register(9403,onReceiveProReward);
         Gateway.register(9405,onReceiveFriendData);
         Gateway.register(9409,onReceiveFriendShareListData);
         Gateway.register(9407,onReceiveSendCard);
      }
      
      private static function onReceiveAllData(param1:ByteArray) : void
      {
         var _loc9_:int = 0;
         var _loc3_:int = 0;
         var _loc7_:int = 0;
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc13_:int = 0;
         var _loc20_:int = 0;
         var _loc5_:int = 0;
         var _loc12_:int = 0;
         _loc5_ = 0;
         var _loc6_:Array = [];
         var _loc10_:Array = [];
         var _loc18_:Array = [];
         var _loc19_:Array = [];
         var _loc17_:int = param1.readShort();
         var _loc21_:int = param1.readShort();
         var _loc4_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         var _loc16_:int = param1.readInt();
         _loc9_ = 0;
         while(_loc9_ < _loc16_)
         {
            _loc3_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc6_.push([_loc3_,_loc7_]);
            _loc9_++;
         }
         _loc11_ = 0;
         while(_loc11_ < 10)
         {
            _loc8_ = param1.readShort();
            _loc13_ = param1.readShort();
            _loc10_.push([_loc8_,_loc13_]);
            _loc11_++;
         }
         var _loc14_:int = param1.readInt();
         _loc20_ = 0;
         while(_loc20_ < _loc14_)
         {
            _loc5_ = param1.readShort();
            _loc18_.push(_loc5_);
            _loc20_++;
         }
         var _loc15_:int = param1.readInt();
         _loc12_ = 0;
         while(_loc12_ < _loc15_)
         {
            _loc5_ = param1.readShort();
            _loc19_.push(_loc5_);
            _loc12_++;
         }
         NewYear2026Control.getInstance().m_materialList = _loc6_;
         NewYear2026Control.getInstance().m_signList = _loc10_;
         NewYear2026Control.getInstance().m_cardRewardList = _loc18_;
         NewYear2026Control.getInstance().m_proRewardLits = _loc19_;
         NewYear2026Control.getInstance().m_currentDay = _loc17_;
         NewYear2026Control.getInstance().m_totalChanllengCount = _loc21_;
         NewYear2026Control.getInstance().m_chanllengCount = _loc4_;
         NewYear2026Control.getInstance().m_totalDrawLotCount = _loc2_;
         NewYear2026Control.getInstance().update();
      }
      
      private static function onReceiveGetReward(param1:ByteArray) : void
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
                  "signDay":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveNewYear2026");
               prompt("领取成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("未签到");
               break;
            case 3:
               prompt("已领奖");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function onReceiveRetroReward(param1:ByteArray) : void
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
                  "retroDay":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveNewYear2026");
               prompt("补签成功");
               break;
            case 1:
               prompt("配置不存在");
               break;
            case 2:
               prompt("已领奖");
               break;
            case 3:
               prompt("元宝不足");
               break;
            case 4:
               prompt("当天无法补签");
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function onReceiveDrawLots(param1:ByteArray) : void
      {
         var _loc8_:String = null;
         var _loc7_:int = 0;
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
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
               ReportLogUtils.send(_loc3_,"receiveNewYear2026");
               NewYear2026Control.getInstance().openDrawLotPanel(_loc2_);
               break;
            case 1:
               prompt("未集齐福字");
               break;
            case 2:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc9_);
         }
      }
      
      private static function onReceiveProReward(param1:ByteArray) : void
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
                  "rewardType":_loc4_,
                  "rewardIndex":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveNewYear2026");
               prompt("领取成功");
               break;
            case 1:
               prompt("奖励不存在");
               break;
            case 2:
               prompt("未到达领取条件");
               break;
            case 3:
               prompt("已领取");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveFriendData(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:String = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc5_:int = 0;
         var _loc10_:Array = [];
         var _loc4_:int = param1.readInt();
         _loc8_ = 0;
         while(_loc8_ < _loc4_)
         {
            _loc7_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc6_ = param1.readUTF();
            _loc3_ = param1.readShort();
            _loc2_ = param1.readShort();
            _loc5_ = param1.readShort();
            _loc10_.push([_loc7_,_loc9_,_loc6_,_loc3_,_loc2_,_loc5_]);
            _loc8_++;
         }
         NewYear2026Control.getInstance().m_friendList = _loc10_;
         NewYear2026Control.getInstance().sortFriendList();
      }
      
      private static function onReceiveFriendShareListData(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc5_:String = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc7_:Array = [];
         var _loc4_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = param1.readUTF();
            _loc3_ = param1.readInt();
            _loc2_ = param1.readShort();
            _loc7_.push([_loc5_,_loc3_,_loc2_]);
            _loc6_++;
         }
         NewYear2026Control.getInstance().m_shareFriendList = _loc7_;
         NewYear2026Control.getInstance().updateShareCardPanel();
      }
      
      private static function onReceiveSendCard(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc6_:int = param1.readShort();
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         if(_loc5_ == 1 && _loc6_ == 0)
         {
            NewYear2026Control.getInstance().openCardSelectPanel();
         }
         switch(_loc6_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "sendCardPlayerId":_loc4_,
                  "sendCardItemId":_loc3_,
                  "sendState":_loc5_
               });
               ReportLogUtils.send(_loc2_,"receiveNewYear2026");
               if(_loc5_ == 2)
               {
                  prompt("赠送成功");
                  NewYear2026Control.getInstance().closeCardSelectPanel();
               }
               break;
            case 1:
               prompt("好友今日收取福卡数量已达上限");
               break;
            case 2:
               prompt("福卡数量不足");
               break;
            default:
               prompt("失败" + _loc6_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

