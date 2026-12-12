package func.theRevenant
{
   import control.room.RoomControl;
   import data.GameData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.fireWork.FireWorkControl;
   import func.hotBloodFight.HotBloodFightControl;
   import net.Gateway;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class TheRevenantCallback
   {
      
      public function TheRevenantCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(9361,onReceiveAllData);
         Gateway.register(9363,onReceiveCallBoss);
         Gateway.register(9365,onReceiveGiveUpBoss);
         Gateway.register(9367,onReceiveEnterPass);
         Gateway.register(9369,onReceiveShare);
         Gateway.register(9377,onReceiveFriendListData);
         Gateway.register(9371,onReceiveHelpData);
         Gateway.register(9373,onReceiveRankData);
         Gateway.register(9375,onReceiveExchange);
      }
      
      private static function onReceiveAllData(param1:ByteArray) : void
      {
         var _loc18_:int = 0;
         var _loc22_:int = 0;
         var _loc20_:int = 0;
         var _loc19_:int = 0;
         var _loc16_:int = 0;
         var _loc11_:int = 0;
         var _loc21_:int = 0;
         var _loc14_:int = 0;
         var _loc25_:int = 0;
         var _loc4_:int = 0;
         var _loc12_:int = 0;
         var _loc5_:int = 0;
         var _loc26_:String = null;
         var _loc23_:int = 0;
         var _loc3_:Array = [];
         var _loc9_:Array = [];
         var _loc24_:Array = [];
         var _loc10_:int = param1.readInt();
         _loc18_ = 0;
         while(_loc18_ < _loc10_)
         {
            _loc22_ = param1.readInt();
            _loc20_ = param1.readInt();
            _loc3_.push([_loc22_,_loc20_]);
            _loc18_++;
         }
         TheRevenantControl.getInstance().m_materialList = _loc3_;
         var _loc7_:int = param1.readInt();
         _loc19_ = 0;
         while(_loc19_ < _loc7_)
         {
            _loc16_ = param1.readInt();
            _loc11_ = param1.readInt();
            _loc9_.push([_loc16_,_loc11_]);
            _loc19_++;
         }
         TheRevenantControl.getInstance().m_exchangeList = _loc9_;
         _loc25_ = param1.readInt();
         _loc4_ = param1.readInt();
         _loc12_ = param1.readInt();
         var _loc15_:int = param1.readInt();
         var _loc2_:int = param1.readShort();
         TheRevenantControl.getInstance().m_currentBossData = [_loc25_,_loc4_,_loc12_,_loc15_,_loc2_];
         var _loc13_:int = param1.readShort();
         var _loc17_:int = param1.readShort();
         TheRevenantControl.getInstance().m_fightCount = _loc13_;
         TheRevenantControl.getInstance().m_fightOtherCount = _loc17_;
         TheRevenantControl.getInstance().m_urProtect = param1.readShort();
         var _loc8_:int = param1.readInt();
         _loc21_ = 0;
         while(_loc21_ < _loc8_)
         {
            _loc14_ = param1.readInt();
            _loc25_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc12_ = param1.readInt();
            _loc5_ = param1.readInt();
            _loc26_ = param1.readUTF();
            _loc24_.push([_loc14_,_loc25_,_loc4_,_loc12_,_loc5_,_loc26_]);
            _loc21_++;
         }
         TheRevenantControl.getInstance().m_FindList = _loc24_;
         TheRevenantControl.getInstance().update();
         var _loc6_:int = 0;
         if(_loc3_ != null)
         {
            _loc23_ = 0;
            while(_loc23_ < _loc3_.length)
            {
               if(_loc3_[_loc23_][0] == 23065)
               {
                  _loc6_ = int(_loc3_[_loc23_][1]);
               }
               _loc23_++;
            }
         }
         TheRevenantControl.getInstance().updateShop(_loc6_);
      }
      
      private static function onReceiveCallBoss(param1:ByteArray) : void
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
                  "type":_loc3_,
                  "bossId":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveTheRevenantCall");
               prompt("成功召唤");
               break;
            case 1:
               prompt("召唤券不足");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveGiveUpBoss(param1:ByteArray) : void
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
                  "roleId":_loc3_,
                  "bossId":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveTheRevenantAbandon");
               prompt("放生成功");
               break;
            case 1:
               prompt("荒神不存在");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveEnterPass(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         var _loc3_:int = param1.readInt();
         TheRevenantControl.getInstance().m_passTotalTime = _loc3_;
         switch(_loc5_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "bossId":_loc4_,
                  "passTime":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveTheRevenantPass");
               RoomControl.getInstance().requestAccessToOnePass(181791);
               TheRevenantControl.getInstance().closePanel();
               FireWorkControl.getInstance().closeEnterPanel();
               break;
            case 1:
               prompt("荒神不存在");
               break;
            case 2:
               prompt("荒神已逃离");
               break;
            case 3:
               prompt("挑战次数不足");
               break;
            case 4:
               prompt("协助次数不足");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveShare(param1:ByteArray) : void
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
                  "roleId":_loc3_,
                  "bossId":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveTheRevenantShare");
               prompt("分享成功");
               break;
            case 1:
               prompt("荒神不存在");
               break;
            case 2:
               prompt("荒神已分享");
               break;
            case 3:
               prompt("该玩家已被分享过了");
               break;
            case 4:
               prompt("好友协助次数已用完，无法分享");
               break;
            case 5:
               prompt("对方还不是你的好友");
               break;
            case 6:
               prompt("好友协助荒神已满，无法分享");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function onReceiveFriendListData(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc7_:int = 0;
         var _loc9_:int = 0;
         var _loc5_:String = null;
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc10_:Array = [];
         var _loc4_:int = param1.readInt();
         _loc8_ = 0;
         while(_loc8_ < _loc4_)
         {
            _loc7_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc5_ = param1.readUTF();
            _loc3_ = param1.readShort();
            _loc2_ = param1.readShort();
            _loc6_ = param1.readShort();
            _loc10_.push([_loc7_,_loc9_,_loc5_,_loc3_,_loc2_,_loc6_]);
            _loc8_++;
         }
         TheRevenantControl.getInstance().m_friendList = _loc10_;
         TheRevenantControl.getInstance().sortFriendList();
      }
      
      private static function onReceiveHelpData(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc12_:int = 0;
         var _loc2_:String = null;
         var _loc10_:int = 0;
         var _loc5_:int = 0;
         var _loc8_:int = 0;
         var _loc11_:int = 0;
         var _loc4_:int = 0;
         _loc12_ = 0;
         _loc2_ = null;
         _loc10_ = 0;
         _loc5_ = 0;
         _loc8_ = 0;
         _loc11_ = 0;
         var _loc13_:Array = [];
         var _loc6_:Array = [];
         var _loc9_:int = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc9_)
         {
            _loc12_ = param1.readShort();
            _loc2_ = param1.readUTF();
            _loc10_ = param1.readInt();
            _loc5_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc11_ = param1.readShort();
            _loc13_.push([_loc12_,_loc2_,_loc10_,_loc5_,_loc8_,_loc11_]);
            _loc3_++;
         }
         var _loc7_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc7_)
         {
            _loc12_ = param1.readShort();
            _loc2_ = param1.readUTF();
            _loc10_ = param1.readInt();
            _loc5_ = param1.readInt();
            _loc8_ = param1.readInt();
            _loc11_ = param1.readShort();
            _loc6_.push([_loc12_,_loc2_,_loc10_,_loc5_,_loc8_,_loc11_]);
            _loc4_++;
         }
         TheRevenantControl.getInstance().m_shareFriendList = _loc13_;
         TheRevenantControl.getInstance().m_shareMyList = _loc6_;
         TheRevenantControl.getInstance().updateHelp();
      }
      
      private static function onReceiveRankData(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:String = null;
         var _loc9_:int = 0;
         var _loc7_:int = 0;
         var _loc10_:Array = [];
         var _loc2_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc8_ = param1.readInt();
            _loc3_ = param1.readUTF();
            _loc9_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc10_.push([_loc8_,_loc3_,_loc9_,_loc7_]);
            _loc6_++;
         }
         var _loc4_:int = param1.readInt();
         var _loc5_:int = param1.readInt();
         TheRevenantControl.getInstance().m_myRankScore = _loc4_;
         TheRevenantControl.getInstance().m_myWinCount = _loc5_;
         TheRevenantControl.getInstance().m_rankList = _loc10_;
         HotBloodFightControl.getInstance().updateRankPanel();
      }
      
      private static function onReceiveExchange(param1:ByteArray) : void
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
                  "exchId":_loc3_,
                  "count":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveTheRevenantExchange");
               prompt("兑换成功");
               break;
            case 1:
               prompt("兑换不存在");
               break;
            case 2:
               prompt("兑换次数已达上限");
               break;
            case 3:
               prompt("战功不足");
               break;
            case 4:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

