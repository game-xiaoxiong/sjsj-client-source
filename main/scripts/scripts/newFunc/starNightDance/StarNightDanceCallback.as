package newFunc.starNightDance
{
   import data.DataChatMsg;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import net.Gateway;
   import net.protocol.chat.Send;
   import newFunc.scorpion.scorpionControl;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class StarNightDanceCallback
   {
      
      public function StarNightDanceCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(1591,receiveAllData);
         Gateway.register(1593,receiveShareLink);
         Gateway.register(1597,receiveTeamData);
         Gateway.register(1607,receiveSupportData);
      }
      
      private static function receiveAllData(param1:ByteArray) : void
      {
         var _loc5_:int = 0;
         var _loc13_:int = 0;
         var _loc11_:int = 0;
         var _loc7_:Array = [];
         var _loc4_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc14_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         _loc5_ = 0;
         while(_loc5_ < _loc9_)
         {
            _loc13_ = param1.readInt();
            _loc11_ = param1.readInt();
            _loc7_.push([_loc13_,_loc11_]);
            _loc5_++;
         }
         var _loc12_:Boolean = param1.readBoolean();
         scorpionControl.getInstance().receiveData(_loc4_,_loc10_,_loc8_,_loc14_,_loc3_,_loc2_,_loc12_);
         scorpionControl.getInstance().teamProgressList = _loc7_;
         scorpionControl.getInstance().m_helpTeamId = _loc6_;
         scorpionControl.getInstance().updatePanel();
         scorpionControl.getInstance().updateCommitMaterialPanel();
         scorpionControl.getInstance().updateEnduranceRacePanel();
      }
      
      private static function receiveShareLink(param1:ByteArray) : void
      {
         var _loc8_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc5_:String = param1.readUTF();
         var _loc2_:String = param1.readUTF();
         var _loc7_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         scorpionControl.getInstance().ShareTurn = _loc3_;
         var _loc9_:String = "help_enduranceRace";
         var _loc4_:DataChatMsg = new DataChatMsg();
         _loc4_.msgStr = _loc5_;
         _loc4_.channelId = 0;
         _loc4_.playerID = _loc7_;
         _loc4_.playerName = _loc2_;
         _loc4_.url = _loc9_;
         switch(_loc8_)
         {
            case 0:
               Send.sendChannelChat(_loc4_);
               break;
            case 1:
               prompt("当前比赛轮次不存在");
               break;
            case 2:
               prompt("当前没有加入车队");
               break;
            case 3:
               prompt("队伍已抵达终点");
         }
      }
      
      private static function receiveTeamData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         switch(_loc5_)
         {
            case 0:
               scorpionControl.getInstance().openEnduranceRacePanel(_loc4_);
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "teamId":_loc3_,
                  "turns":_loc4_
               });
               ReportLogUtils.send(_loc2_,"enduranceRace");
               prompt("成功加入车队");
               break;
            case 1:
               prompt("场次不存在");
               break;
            default:
               prompt("error_" + _loc5_);
         }
      }
      
      private static function receiveSupportData(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc9_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         var _loc8_:int = param1.readInt();
         var _loc7_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         switch(_loc10_)
         {
            case 0:
               prompt("车队成功前进" + _loc3_ + "里程，获得原初激情*" + _loc7_);
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "currentTurns":_loc4_,
                  "myTeamId":_loc6_,
                  "supportTeamId":_loc8_,
                  "rewardNum":_loc7_
               });
               ReportLogUtils.send(_loc2_,"enduranceRace");
               break;
            case 1:
               prompt("车队不存在");
               break;
            case 2:
               prompt("道具不存在或道具数量不足");
               break;
            case 3:
               prompt("当前不能助力其他车队");
               break;
            case 4:
               prompt("请输入正确的道具数量");
               break;
            case 5:
               prompt("场次不存在");
               break;
            case 6:
               prompt("车队已抵达终点");
         }
      }
      
      private static function receiveRedLineData(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc15_:int = 0;
         var _loc11_:int = 0;
         var _loc23_:int = 0;
         var _loc16_:int = 0;
         var _loc9_:int = 0;
         _loc16_ = 0;
         var _loc13_:int = 0;
         var _loc17_:int = 0;
         var _loc14_:int = 0;
         var _loc18_:Array = [];
         var _loc3_:Array = [];
         var _loc21_:Array = [];
         var _loc12_:Array = [];
         var _loc22_:int = param1.readInt();
         var _loc20_:int = param1.readInt();
         var _loc19_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         var _loc7_:int = int(param1.readBoolean());
         var _loc5_:int = param1.readInt();
         _loc8_ = 0;
         while(_loc8_ < _loc5_)
         {
            _loc15_ = param1.readInt();
            _loc18_.push(_loc15_);
            _loc8_++;
         }
         var _loc6_:int = param1.readInt();
         _loc11_ = 0;
         while(_loc11_ < _loc6_)
         {
            _loc23_ = param1.readInt();
            _loc16_ = param1.readInt();
            _loc3_[_loc23_] = _loc16_;
            _loc11_++;
         }
         var _loc2_:int = param1.readInt();
         _loc9_ = 0;
         while(_loc9_ < _loc2_)
         {
            _loc16_ = param1.readInt();
            _loc13_ = param1.readInt();
            _loc21_.push([_loc16_,_loc13_]);
            _loc9_++;
         }
         var _loc4_:int = param1.readInt();
         _loc17_ = 0;
         while(_loc17_ < _loc4_)
         {
            _loc14_ = param1.readInt();
            _loc12_.push(_loc14_);
            _loc17_++;
         }
         StarNightDanceControl.getInstance().avatarArr = _loc18_;
         StarNightDanceControl.getInstance().danceArr = _loc3_;
         StarNightDanceControl.getInstance().lineArr = _loc21_;
         StarNightDanceControl.getInstance().keyArr = _loc12_;
         StarNightDanceControl.getInstance().receiveData(_loc22_,_loc20_,_loc19_,_loc10_,_loc7_);
         StarNightDanceControl.getInstance().update();
         StarNightDanceControl.getInstance().updateHitOffPanel();
      }
      
      private static function receiveRedLineLink(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readShort();
         StarNightDanceControl.getInstance().updateHitOffPanel();
         switch(_loc4_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "linkSuccess":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveStarNightDance");
               break;
            case 1:
               prompt("已经结缘过了");
               break;
            case 2:
               prompt("道具不足 每次相连需要传讯飞星*5");
         }
         switch(_loc3_ - 1)
         {
            case 0:
               prompt("【良缘夙缔，佳偶天成】 奖励织情缘结*30");
               break;
            case 1:
               prompt("【飞星一线，相识即缘】 奖励织情缘结*10");
               break;
            case 2:
               prompt("【一别两宽，各自安好】 奖励织情缘结*10");
               break;
            case 3:
               prompt("【笃情相思，缘分未至】 奖励织情缘结*10,");
         }
      }
      
      private static function receiveBigReward(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc3_:int = param1.readShort();
         switch(_loc3_)
         {
            case 0:
               prompt("领取成功");
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "getBigReward":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveStarNightDance");
               break;
            case 1:
               prompt("未到达领取条件");
               break;
            case 2:
               prompt("背包满");
               break;
            case 3:
               prompt("已领取该奖励");
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

