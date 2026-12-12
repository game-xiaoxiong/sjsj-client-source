package newFunc.qiHunPass.data
{
   import cfg.Global;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import data.ServerList;
   import data.propData.PropBaseData;
   import event.LocalEvent;
   import flash.utils.ByteArray;
   import net.Gateway;
   import newFunc.qiHunPass.QiHunPassControl;
   import newFunc.teamHall.TeamRoomData;
   import ui.godSelected.GodSelectedControl;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   import utils.ReportLogUtils;
   
   public class QiHunPassCallback
   {
      
      private static const MODEL_NAME:Array = ["","普通","精英","冒险","无双","炼狱"];
      
      public function QiHunPassCallback()
      {
         super();
      }
      
      public static function initRegesters() : void
      {
         Gateway.register(30370,onReceiveAllData);
         Gateway.register(30372,onReceiveMatch);
         Gateway.register(30373,onReceivePlayerInfo);
         Gateway.register(30374,onReceivePassInfo);
         Gateway.register(30376,onReceiveData);
         Gateway.register(30378,onReceiveReward);
         Gateway.register(30380,onReceiveChangeRoom);
         Gateway.register(1225,onReceiveExchange);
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
         QiHunPassControl.getInstance().m_chanllengeCount = _loc3_;
         QiHunPassControl.getInstance().m_teamList = _loc2_;
         QiHunPassControl.getInstance().updateFindPanel();
         QiHunPassControl.getInstance().updatePanel();
      }
      
      private static function onReceiveMatch(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc4_:int = param1.readShort();
         var _loc3_:int = param1.readInt();
         QiHunPassControl.getInstance().setMatchState(_loc3_);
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
               ReportLogUtils.send(_loc2_,"receiveQiHunRelic");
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
         var _loc7_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:int = param1.readInt();
         QiHunPassControl.getInstance().m_gameOwnerSelectId = _loc3_;
         var _loc4_:int = param1.readInt();
         _loc7_ = 0;
         while(_loc7_ < _loc4_)
         {
            _loc5_ = param1.readInt();
            _loc6_ = param1.readShort();
            _loc8_ = param1.readShort();
            _loc2_.push([_loc5_,_loc6_,_loc8_]);
            _loc7_++;
         }
         QiHunPassControl.getInstance().m_playerList = _loc2_;
         QiHunPassControl.getInstance().updatePanel();
      }
      
      private static function onReceivePassInfo(param1:ByteArray) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc11_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:Object = null;
         var _loc7_:int = 0;
         var _loc13_:Array = [];
         var _loc12_:QiHunPassControl = QiHunPassControl.getInstance();
         var _loc5_:int = param1.readInt();
         var _loc8_:int = param1.readShort();
         var _loc6_:int = param1.readInt();
         _loc3_ = 0;
         while(_loc3_ < _loc6_)
         {
            _loc2_ = param1.readInt();
            _loc4_ = param1.readInt();
            _loc13_.push([_loc2_,_loc4_]);
            _loc3_++;
         }
         _loc13_.sort(sortResultList);
         _loc12_.m_endResult = _loc8_;
         _loc12_.m_resultList = _loc13_;
         _loc12_.openEndPanel();
         if(_loc8_ == 1)
         {
            _loc11_ = _loc12_.getModelIndexByAdId(_loc5_);
            _loc9_ = _loc12_.getPassTypeByAdId(_loc5_);
            _loc10_ = _loc12_.getModelReward(_loc9_,_loc11_ + 1);
            _loc7_ = int(_loc10_ ? int(_loc10_["AdId"]) : 0);
            if(_loc9_ > 0 && _loc11_ > 0 && _loc10_ && _loc11_ + 1 < MODEL_NAME.length && _loc7_ > 0 && !AdventureModel.getInstance().checkAdventureOpenStatus(_loc7_))
            {
               prompt("已解锁" + MODEL_NAME[_loc11_ + 1] + "难度");
            }
         }
      }
      
      private static function onReceiveData(param1:ByteArray) : void
      {
         var _loc9_:int = 0;
         var _loc2_:int = 0;
         var _loc11_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc12_:Array = [];
         var _loc10_:Array = [];
         var _loc4_:int = param1.readShort();
         var _loc8_:int = param1.readInt();
         _loc9_ = 0;
         while(_loc9_ < _loc8_)
         {
            _loc2_ = param1.readInt();
            _loc12_.push(_loc2_);
            _loc9_++;
         }
         var _loc3_:int = param1.readInt();
         _loc11_ = 0;
         while(_loc11_ < _loc3_)
         {
            _loc5_ = param1.readShort();
            _loc7_ = param1.readInt();
            _loc6_ = param1.readShort();
            _loc10_.push([_loc5_,_loc7_,_loc6_]);
            _loc11_++;
         }
         QiHunPassControl.getInstance().m_chanllengCountToday = _loc4_;
         QiHunPassControl.getInstance().m_taskRewardList = _loc10_;
         QiHunPassControl.getInstance().updatePanel();
      }
      
      private static function onReceiveReward(param1:ByteArray) : void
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
               ReportLogUtils.send(_loc2_,"receiveQiHunRelic");
               QiHunPassControl.getInstance().updateRewardPanel();
               break;
            case 1:
               prompt("任务未完成");
               break;
            case 2:
               prompt("奖励已领取");
               break;
            case 3:
               prompt("背包满");
               break;
            default:
               prompt("失败" + _loc4_);
         }
      }
      
      private static function onReceiveChangeRoom(param1:ByteArray) : void
      {
         var _loc3_:int = param1.readShort();
         var _loc2_:int = param1.readInt();
         switch(_loc3_)
         {
            case 0:
               QiHunPassControl.getInstance().m_gameOwnerSelectId = _loc2_;
               QiHunPassControl.getInstance().hideTeamSelectPanel();
               QiHunPassControl.getInstance().updatePanel();
               prompt("副本已变更");
               break;
            case 1:
               prompt("当前房间不存在");
               break;
            case 2:
               prompt("副本不存在");
               break;
            case 3:
               prompt("已经在该副本中了");
               break;
            case 4:
               prompt("副本未解锁");
               break;
            default:
               prompt("失败" + _loc3_);
         }
      }
      
      private static function onReceiveExchange(param1:ByteArray) : void
      {
         var _loc2_:Array = null;
         var _loc5_:int = param1.readShort();
         var _loc6_:int = param1.readInt();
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
                  "qiHunId":_loc6_,
                  "soulId":_loc4_,
                  "nums":_loc3_
               });
               ReportLogUtils.send(_loc2_,"receiveQiHunExchange");
               prompt("成功兑换专属碎片");
               GodSelectedControl.getInstance().closeQiHunExchangePanel();
               Global.g_LocalEvents.dispatchEvent(new LocalEvent("WeaponGhostBagChange"));
               break;
            case 1:
               prompt("器魂不存在");
               break;
            case 2:
               prompt("非专属武魂器魂不可兑换");
               break;
            case 3:
               prompt("非金色器魂不可兑换");
               break;
            default:
               prompt("失败" + _loc5_);
         }
      }
      
      private static function prompt(param1:String) : void
      {
         PromptControl.getInstance().autoDestroyText(param1);
      }
      
      private static function sortResultList(param1:Array, param2:Array) : int
      {
         var _loc3_:PropBaseData = GameData.g_propList.getProp(int(param1[0]));
         var _loc6_:PropBaseData = GameData.g_propList.getProp(int(param2[0]));
         var _loc7_:int = int(_loc3_ ? int(_loc3_.quality) : 0);
         var _loc8_:int = int(_loc6_ ? int(_loc6_.quality) : 0);
         var _loc4_:int = int(param1 ? int(param1[0]) : 0);
         var _loc5_:int = int(param2 ? int(param2[0]) : 0);
         if(_loc7_ != _loc8_)
         {
            return _loc8_ - _loc7_;
         }
         return _loc4_ - _loc5_;
      }
   }
}

