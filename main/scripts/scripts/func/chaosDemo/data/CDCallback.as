package func.chaosDemo.data
{
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.chaosDemo.ChaosDemoControl;
   import net.Gateway;
   import newFunc.teamHall.TeamRoomData;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class CDCallback
   {
      
      public function CDCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30358,onReceiveAllData);
         Gateway.register(30360,onReceiveMatch);
         Gateway.register(30361,onReceivePlayerInfo);
         Gateway.register(30363,onReceiveData);
         Gateway.register(30364,onReceivePassInfo);
         Gateway.register(30366,onReceiveRank);
         Gateway.register(30368,onReceiveChallengReward);
      }
      
      private static function onReceiveAllData(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc4_:TeamRoomData = null;
         var _loc2_:Array = [];
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc4_ = new TeamRoomData();
            _loc4_.initData(param1);
            _loc2_.push(_loc4_);
            _loc6_++;
         }
         ChaosDemoControl.getInstance().m_chanllengeCount = _loc3_;
         ChaosDemoControl.getInstance().m_teamList = _loc2_;
         ChaosDemoControl.getInstance().update();
      }
      
      private static function onReceiveMatch(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         ChaosDemoControl.getInstance().setMatchState(_loc3_);
         switch(_loc4_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "matchState":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveChaosDemo");
               if(_loc3_ == 1)
               {
                  prompt("匹配中");
               }
               else
               {
                  prompt("取消匹配");
               }
               break;
            case 1:
               prompt("无权开启匹配");
               break;
            case 2:
               prompt("已经是该状态了");
               break;
            case 3:
               prompt("当前房间人数已满");
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function onReceivePlayerInfo(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc3_)
         {
            _loc4_ = param1.readInt();
            _loc5_ = param1.readShort();
            _loc2_.push([_loc4_,_loc5_]);
            _loc6_++;
         }
         ChaosDemoControl.getInstance().m_playerList = _loc2_;
         ChaosDemoControl.getInstance().update();
      }
      
      private static function onReceiveData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc13_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:Array = null;
         var _loc14_:int = 0;
         var _loc9_:int = 0;
         var _loc12_:int = 0;
         var _loc17_:int = 0;
         var _loc11_:String = null;
         var _loc8_:Array = [];
         var _loc6_:Array = [];
         var _loc2_:int = param1.readShort();
         var _loc10_:String = param1.readUTF();
         var _loc18_:String = param1.readUTF();
         var _loc15_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc15_)
         {
            _loc13_ = param1.readShort();
            _loc8_.push(_loc13_);
            _loc4_++;
         }
         var _loc16_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc16_)
         {
            _loc3_ = param1.readInt();
            _loc5_ = [];
            _loc14_ = param1.readInt();
            _loc9_ = 0;
            while(_loc9_ < _loc14_)
            {
               _loc12_ = param1.readInt();
               _loc17_ = param1.readInt();
               _loc11_ = param1.readUTF();
               _loc5_.push([_loc12_,_loc17_,_loc11_]);
               _loc9_++;
            }
            _loc6_.push([_loc3_,_loc5_]);
            _loc7_++;
         }
         ChaosDemoControl.getInstance().m_boss = _loc2_;
         ChaosDemoControl.getInstance().m_totalSelfDmgToday = ChaosDemoControl.getInstance().formatWanStr(_loc10_);
         ChaosDemoControl.getInstance().m_totalTeamDmg = _loc18_;
         ChaosDemoControl.getInstance().m_challengRewardList = _loc8_;
         ChaosDemoControl.getInstance().m_logList = _loc6_;
         ChaosDemoControl.getInstance().update();
         ChaosDemoControl.getInstance().updateChallengRewardPanel();
         ChaosDemoControl.getInstance().updateChallengLogPanel();
      }
      
      private static function onReceivePassInfo(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc10_:Array = [];
         var _loc7_:Array = [];
         var _loc5_:int = param1.readShort();
         var _loc11_:int = param1.readShort();
         var _loc9_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         _loc10_ = [_loc5_,_loc11_,_loc9_,_loc6_];
         _loc8_ = 0;
         while(_loc8_ < _loc2_)
         {
            _loc3_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc7_.push([_loc3_,_loc4_]);
            _loc8_++;
         }
         ChaosDemoControl.getInstance().m_resultList = _loc10_;
         ChaosDemoControl.getInstance().m_resultPlayerInfo = _loc7_;
         ChaosDemoControl.getInstance().openPassEndPanel();
      }
      
      private static function onReceiveRank(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc3_:String = null;
         var _loc8_:Array = [];
         var _loc4_:String = param1.readUTF();
         var _loc2_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc2_)
         {
            _loc6_ = param1.readShort();
            _loc7_ = param1.readUTF();
            _loc3_ = param1.readUTF();
            _loc8_.push([_loc6_,_loc7_,_loc3_]);
            _loc5_++;
         }
         ChaosDemoControl.getInstance().m_totalSelfDmg = ChaosDemoControl.getInstance().formatWanStr(_loc4_);
         ChaosDemoControl.getInstance().m_rankList = _loc8_;
         ChaosDemoControl.getInstance().updateRankPanel();
      }
      
      private static function onReceiveChallengReward(param1:ByteArray) : void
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
                  "challengRewardId":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveChaosDemo");
               break;
            case 1:
               prompt("奖励不存在");
               break;
            case 2:
               prompt("未达到领取条件");
               break;
            case 3:
               prompt("已领取");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

