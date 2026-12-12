package func.desperatePass
{
   import control.pass.PassControl;
   import data.GameData;
   import data.PlayerData;
   import data.ServerList;
   import flash.utils.ByteArray;
   import func.hotBloodFight.HotBloodFightControl;
   import func.theRevenant.TheRevenantControl;
   import net.Gateway;
   import newFunc.teamHall.TeamRoomData;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.DateManage;
   import utils.ReportLogUtils;
   
   public class DesperatePassCallback
   {
      
      public function DesperatePassCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30341,onReceiveAllData);
         Gateway.register(30343,onReceiveMatch);
         Gateway.register(30345,onReceiveSelectSoul);
         Gateway.register(30346,onReceiveFightData);
         Gateway.register(30347,onReceiveSkillData);
         Gateway.register(30349,onReceiveSelectSkillOrBuff);
         Gateway.register(30351,onReceiveRankData);
         Gateway.register(30353,onReceiveExchData);
         Gateway.register(30355,onReceiveExch);
         Gateway.register(30356,onReceiveResult);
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
         DesperatePassControl.getInstance().m_chanllengeCount = _loc3_;
         DesperatePassControl.getInstance().m_teamList = _loc2_;
         DesperatePassControl.getInstance().update();
      }
      
      private static function onReceiveMatch(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         DesperatePassControl.getInstance().setMatchState(_loc3_);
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
               ReportLogUtils.send(_loc2_,"receiveDesperatePass");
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
      
      private static function onReceiveSelectSoul(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc3_:Array = null;
         var _loc2_:Array = [];
         var _loc10_:int = param1.readShort();
         var _loc8_:int = param1.readShort();
         var _loc4_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            _loc5_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc6_ = param1.readShort();
            _loc2_.push([_loc5_,_loc9_,_loc6_]);
            _loc7_++;
         }
         DesperatePassControl.getInstance().m_soulList = _loc2_;
         DesperatePassControl.getInstance().update();
         if(!_loc8_)
         {
            return;
         }
         switch(_loc10_)
         {
            case 0:
               _loc3_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "playerId":_loc5_,
                  "selectSoulId":_loc9_
               });
               ReportLogUtils.send(_loc3_,"receiveDesperatePass");
               prompt("武魂出战成功");
               break;
            case 1:
               prompt("房间不存在");
               break;
            case 2:
               prompt("该武魂已经被选择了");
               break;
            case 3:
               prompt("请选择武魂");
               break;
            default:
               prompt("失败" + _loc10_);
         }
      }
      
      private static function onReceiveFightData(param1:ByteArray) : void
      {
         var _loc8_:PlayerData = null;
         var _loc2_:Array = [];
         var _loc3_:int = param1.readInt();
         var _loc4_:int = param1.readInt();
         var _loc6_:int = param1.readInt();
         var _loc7_:int = param1.readShort();
         var _loc5_:int = param1.readInt();
         if(_loc3_ != 0)
         {
            _loc8_ = GameData.g_playerList.getPlayer(_loc3_);
            if(_loc8_)
            {
               PassControl.getInstance().addRoleDamageDesperatePass(_loc8_,_loc4_,_loc6_);
            }
         }
         DesperatePassControl.getInstance().m_desperateLv = _loc7_;
         DesperatePassControl.getInstance().m_desperateExp = _loc5_;
      }
      
      private static function onReceiveSkillData(param1:ByteArray) : void
      {
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc16_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:Array = [];
         var _loc4_:Array = [];
         var _loc12_:Array = [];
         var _loc15_:int = param1.readInt();
         var _loc10_:int = param1.readShort();
         var _loc13_:int = param1.readShort();
         if(_loc13_ == 1)
         {
            DesperatePassControl.getInstance().closeSkillLvSelectPanel();
            return;
         }
         var _loc11_:int = param1.readShort();
         if(_loc11_ == 0)
         {
            DesperatePassControl.getInstance().m_selectedPeopleNum = _loc10_;
            DesperatePassControl.getInstance().openSkillLvSelectPanel();
            return;
         }
         _loc7_ = 0;
         while(_loc7_ < 3)
         {
            _loc6_ = param1.readShort();
            _loc16_ = param1.readInt();
            _loc3_.push([_loc6_,_loc16_]);
            _loc7_++;
         }
         _loc8_ = 0;
         while(_loc8_ < 3)
         {
            _loc2_ = param1.readInt();
            _loc4_.push(_loc2_);
            _loc8_++;
         }
         _loc9_ = 0;
         while(_loc9_ < 3)
         {
            _loc5_ = param1.readInt();
            _loc12_.push(_loc5_);
            _loc9_++;
         }
         DesperatePassControl.getInstance().m_cardList = _loc3_;
         DesperatePassControl.getInstance().m_mySkillList = _loc4_;
         DesperatePassControl.getInstance().m_myBuffList = _loc12_;
         var _loc17_:int = int(DateManage.getInstance().getTime().time);
         var _loc14_:int = _loc15_ * 1000 - _loc17_;
         _loc14_ = int(_loc14_ > 0 ? _loc14_ : 0);
         if(DesperatePassControl.getInstance().m_leftSelectTime < _loc14_)
         {
            DesperatePassControl.getInstance().m_leftSelectTime = _loc14_;
         }
         DesperatePassControl.getInstance().m_selectedPeopleNum = _loc10_;
         DesperatePassControl.getInstance().openSkillLvSelectPanel();
      }
      
      private static function onReceiveSelectSkillOrBuff(param1:ByteArray) : void
      {
         var _loc7_:String = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = null;
         var _loc6_:Array = [];
         var _loc8_:int = param1.readShort();
         var _loc5_:int = param1.readShort();
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            _loc4_ = param1.readInt();
            _loc7_ = _loc7_ + _loc4_ + ",";
            _loc6_.push(_loc4_);
            _loc3_++;
         }
         switch(_loc8_)
         {
            case 0:
               _loc2_ = new Array({
                  "lineId":ServerList.lineId,
                  "pid":GameData.me.id.toString(),
                  "name":GameData.me.name,
                  "time":CommonUtils.getTimeDesc(),
                  "server":CommonUtils.getServerDesc(),
                  "ifSystemSelect":_loc5_,
                  "myBuff":_loc7_
               });
               ReportLogUtils.send(_loc2_,"receiveDesperatePass");
               if(_loc5_ == 1)
               {
                  prompt("选择成功");
               }
               if(_loc5_ == 2)
               {
                  prompt("系统已自动选择");
               }
               DesperatePassControl.getInstance().m_myBuff = _loc6_;
               break;
            case 1:
               prompt("您已选择完毕，请等待队友选择");
               break;
            case 2:
               prompt("技能不存在");
               break;
            default:
               prompt("失败" + _loc8_);
         }
      }
      
      private static function onReceiveRankData(param1:ByteArray) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:String = null;
         var _loc8_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:Array = [];
         var _loc2_:int = param1.readInt();
         _loc6_ = 0;
         while(_loc6_ < _loc2_)
         {
            _loc7_ = param1.readInt();
            _loc3_ = param1.readUTF();
            _loc8_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc9_.push([_loc7_,_loc3_,_loc8_,_loc4_]);
            _loc6_++;
         }
         var _loc5_:int = param1.readInt();
         var _loc10_:int = param1.readInt();
         DesperatePassControl.getInstance().m_myRankScore = _loc5_;
         DesperatePassControl.getInstance().m_myKillCount = _loc10_;
         DesperatePassControl.getInstance().m_rankList = _loc9_;
         HotBloodFightControl.getInstance().updateRankPanel();
      }
      
      private static function onReceiveExchData(param1:ByteArray) : void
      {
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:Array = [];
         var _loc5_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc6_ = param1.readInt();
            _loc7_ = param1.readInt();
            _loc3_.push([_loc6_,_loc7_]);
            _loc4_++;
         }
         DesperatePassControl.getInstance().m_materialCount = _loc5_;
         DesperatePassControl.getInstance().m_exchangeList = _loc3_;
         TheRevenantControl.getInstance().updateShop(_loc5_);
      }
      
      private static function onReceiveExch(param1:ByteArray) : void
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
                  "exchCount":_loc4_
               });
               ReportLogUtils.send(_loc2_,"receiveDesperatePassExch");
               prompt("兑换成功");
               break;
            case 1:
               prompt("没有该兑换");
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
      
      private static function onReceiveResult(param1:ByteArray) : void
      {
         var _loc8_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc9_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = [];
         var _loc12_:Array = [];
         var _loc5_:int = param1.readShort();
         var _loc11_:int = param1.readInt();
         _loc6_ = param1.readInt();
         var _loc10_:int = param1.readInt();
         var _loc2_:int = param1.readInt();
         _loc8_ = 0;
         while(_loc8_ < _loc2_)
         {
            _loc3_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc9_ = param1.readInt();
            _loc6_ = param1.readInt();
            _loc7_.push([_loc3_,_loc4_,_loc9_,_loc6_]);
            _loc8_++;
         }
         _loc12_ = [_loc5_,_loc11_,_loc6_,_loc10_];
         DesperatePassControl.getInstance().m_resultList = _loc12_;
         DesperatePassControl.getInstance().m_resultPlayerInfo = _loc7_;
         DesperatePassControl.getInstance().openPassEndPanel();
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
   }
}

