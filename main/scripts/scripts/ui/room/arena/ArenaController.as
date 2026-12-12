package ui.room.arena
{
   import cfg.Global;
   import control.compete.CompeteChannelDataControl;
   import control.room.RoomControl;
   import control.room.RoomPlayerItemData;
   import control.room.RoomStateData;
   import data.GameData;
   import data.ServerList;
   import data.propData.ChatGoods;
   import data.propData.PropBaseData;
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import net.protocol.chat.Send;
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   
   public class ArenaController
   {
      
      private static var m_instance:ArenaController;
      
      private var m_xmlReward:Object;
      
      private var m_xmlRewardInfo:Object;
      
      private var m_lastFightTime:int;
      
      private var m_isPK:int;
      
      private var m_winNum:int;
      
      private var m_time:Timer = new Timer(1000,1);
      
      private var _msg:String;
      
      private var m_rewardTips:Array = ["","获得连胜，得到奖励：","挑战擂主成功，得到奖励：","见证了擂主的不败传奇，得到奖励：","见证了一颗新星的上升，得到奖励："];
      
      public function ArenaController()
      {
         super();
         m_xmlReward = Global.g_ResourcesManager.getResXMLObject("propArenaPKReward");
         m_xmlRewardInfo = Global.g_ResourcesManager.getResXMLObject("propArenaCompetitionReward");
         m_time.addEventListener("timerComplete",onTimeComp);
      }
      
      public static function get instance() : ArenaController
      {
         if(!m_instance)
         {
            m_instance = new ArenaController();
         }
         return m_instance;
      }
      
      public function onOpenArenaPanel() : void
      {
         var _loc3_:int = 0;
         if(!ServerList.checkIsSpecialLineOnly())
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("擂台赛只在1~6线开启");
            return;
         }
         if(RoomControl.getInstance().isInRoom)
         {
            RoomControl.getInstance().requestLeaveRoom();
         }
         var _loc4_:int;
         switch((_loc4_ = CompeteChannelDataControl.getInstance().getChannelBySoulInArena(GameData.me.soulID)) - 19)
         {
            case 0:
               _loc3_ = 0;
               break;
            case 1:
               _loc3_ = 1;
               break;
            case 2:
               _loc3_ = 2;
         }
         var _loc1_:int = 1 + _loc3_;
         var _loc2_:int = int(CompeteChannelDataControl.ROOM_ARENA_TYPE_ARR[_loc1_]);
         RoomControl.getInstance().setRoomType(_loc2_);
         RoomControl.getInstance().openHallPanel(12,true);
      }
      
      public function getRewardXMLByKillNum(param1:int) : Object
      {
         var _loc3_:int = 0;
         for each(var _loc2_:Object in m_xmlReward)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_.SuccessionCnt);
               if(_loc3_ == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getRewardXMLStrByKillNum(param1:int, param2:String) : String
      {
         var _loc3_:Object = getRewardXMLByKillNum(param1);
         if(_loc3_ == null)
         {
            return "";
         }
         return _loc3_[param2];
      }
      
      public function getRewardXMLByIndex(param1:int) : Object
      {
         var _loc3_:int = 0;
         for each(var _loc2_:Object in m_xmlReward)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               if(++_loc3_ == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getRewardXMLStr(param1:int, param2:String) : String
      {
         var _loc3_:Object = getRewardXMLByIndex(param1);
         if(_loc3_ == null)
         {
            return "";
         }
         return _loc3_[param2];
      }
      
      public function getRewardInfoXMLByIndex(param1:int) : Object
      {
         var _loc3_:int = 0;
         for each(var _loc2_:Object in m_xmlRewardInfo)
         {
            if(_loc2_ && !(_loc2_ is String))
            {
               _loc3_ = int(_loc2_.RewardId);
               if(_loc3_ == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      public function getRewardInfoXMLStr(param1:int, param2:String) : String
      {
         var _loc3_:Object = getRewardInfoXMLByIndex(param1);
         if(_loc3_ == null)
         {
            return "";
         }
         return _loc3_[param2];
      }
      
      public function onSetArenaData(param1:int, param2:int, param3:int) : void
      {
         this.m_lastFightTime = param1;
         this.m_isPK = param2;
         RoomControl.getInstance().refresh();
         if(RoomControl.getInstance().stateData.isRoomOwner)
         {
            sendKillNumInfo(param3);
         }
      }
      
      public function onSetKillNum(param1:int) : void
      {
         this.m_winNum = param1;
         RoomControl.getInstance().refresh();
      }
      
      public function get lastFightTime() : int
      {
         return m_lastFightTime;
      }
      
      public function get isPK() : int
      {
         return m_isPK;
      }
      
      public function get winNum() : int
      {
         return m_winNum;
      }
      
      public function isCanSwitchSoul(param1:int) : Boolean
      {
         var _loc2_:RoomStateData = RoomControl.getInstance().stateData;
         if(_loc2_.isInBattle || _loc2_.isHideAll || !_loc2_.isRoomOpen)
         {
            return true;
         }
         if(!_loc2_.nowIsInRoom)
         {
            return true;
         }
         if(RoomControl.getInstance().checkCurrentType() != 12)
         {
            return true;
         }
         var _loc4_:SoulSlotData = SoulModel.getInstance().getSoul(param1);
         var _loc5_:int = CompeteChannelDataControl.getInstance().getChannelBySoul(_loc4_.itemId,_loc4_.ball.soulBallLv);
         var _loc3_:int = RoomControl.getInstance().stateData.roomType;
         if(_loc3_ != CompeteChannelDataControl.ROOM_ARENA_TYPE_ARR[4] && _loc5_ != _loc3_)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("在该房间不能出战该武魂哦");
            return false;
         }
         return true;
      }
      
      public function onShowReward(param1:int, param2:int, param3:int) : void
      {
         var _loc5_:* = null;
         var _loc4_:RoomPlayerItemData = RoomControl.getInstance().stateData.getRoomPlayerById(param1);
         if(_loc4_ == null)
         {
            return;
         }
         if(m_time.running)
         {
            onTimeComp(null);
            m_time.stop();
            m_time.reset();
            m_time.repeatCount = 1;
         }
         if(_loc4_.seat == 2)
         {
            _msg = _loc4_.playerData.name + m_rewardTips[param2];
         }
         else
         {
            _msg = _loc4_.playerData.name + m_rewardTips[param2 + 2];
         }
         var _loc7_:String = ArenaController.instance.getRewardInfoXMLStr(param3,"RewardList");
         var _loc8_:Array = _loc7_.split(/,/);
         var _loc6_:PropBaseData = GameData.g_propList.getProp(int(_loc8_[0]));
         if(_loc6_)
         {
            _msg += _loc6_.name + "x" + int(_loc8_[1]);
         }
         m_time.start();
      }
      
      private function sendKillNumInfo(param1:int) : void
      {
         var _loc2_:String = null;
         if(param1 < 5)
         {
            return;
         }
         _loc2_ = CommonUtils.getChineseNumStr(param1);
         var _loc3_:ChatGoods = new ChatGoods();
         _loc3_.putPlayer(1,GameData.me);
         _loc3_.putStr(2,_loc2_);
         Send.sendTextMsgItems(9,4051,_loc3_);
      }
      
      private function onTimeComp(param1:TimerEvent) : void
      {
         PromptControl.getInstance().autoDestroyText(_msg);
      }
      
      public function updateWinKillNum() : void
      {
         var _loc1_:RoomPlayerItemData = RoomControl.getInstance().stateData.getRoomPlayerByIndex(1);
         var _loc2_:RoomPlayerItemData = RoomControl.getInstance().stateData.getRoomPlayerByIndex(2);
         if(_loc1_ == null && _loc2_ == null)
         {
            onSetKillNum(0);
         }
      }
   }
}

