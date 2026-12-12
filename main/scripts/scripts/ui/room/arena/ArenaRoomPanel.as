package ui.room.arena
{
   import cfg.Global;
   import control.room.RoomControl;
   import control.room.RoomStateData;
   import data.DataChatMsg;
   import data.GameData;
   import data.propData.PropBaseData;
   import event.ParameterEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.areavote.AreaVoteControll;
   import net.protocol.arenapk.ArenaPKSend;
   import ui.profile.PKClock;
   import ui.room.ArenaPlayerItem;
   import ui.room.pkInvite.PKAudiencePanel;
   import ui.room.pkInvite.PKInviteRoomPanel;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   
   public class ArenaRoomPanel extends PKInviteRoomPanel
   {
      
      private var m_roomNameArr:Array = ["一组大厅","二组大厅","三组大厅","混战频道"];
      
      private var m_rewardKillNum:Array = [2,3,5,7,9,15];
      
      private var m_vecRewards:Vector.<F_absGrid>;
      
      private var m_vecKillNum:Vector.<MovieClip>;
      
      private var m_txtOpenDate:F_label;
      
      private var m_txtOpenTime:F_label;
      
      private var m_btnApply:F_button;
      
      private var m_iTime:int;
      
      private var m_iType:int;
      
      private var m_textMode:F_label;
      
      private var m_txtArenaName:F_label;
      
      private var m_txtPassName:F_label;
      
      private var m_mcLockPK:PKClock;
      
      private var m_mcProgress:MovieClip;
      
      private var m_xml:Object;
      
      private var m_index:int;
      
      public function ArenaRoomPanel(param1:MovieClip)
      {
         super(param1);
         this.m_playerNum = 2;
         m_roomName = "擂台房间";
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         this.layer = 8;
         m_resourceList = ["ArenaRoomUI"];
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_ArenaRoom_MainUI") as MovieClip;
         super.createChildren();
      }
      
      override protected function checkIfShow(param1:RoomStateData) : Boolean
      {
         if(RoomControl.getInstance().checkCurrentType() == 12)
         {
            return true;
         }
         return false;
      }
      
      override protected function initName() : void
      {
         var _loc1_:String = null;
         var _loc2_:Array = null;
         var _loc3_:int = 0;
         var _loc6_:String = null;
         var _loc7_:Array = null;
         var _loc5_:PropBaseData = null;
         m_audiencePanel = new PKAudiencePanel(m_mainView["fla_mcPlayerAudience"],null,0);
         m_audiencePanel.visible = true;
         var _loc4_:int = 0;
         m_playerArr = [];
         _loc4_ = 0;
         while(_loc4_ < this.m_playerNum)
         {
            m_playerArr.push(new ArenaPlayerItem(m_mainView["fla_mcPlayer" + _loc4_],_loc4_ + 1));
            _loc4_++;
         }
         trace("m_playerArr",m_playerArr);
         m_vecRewards = new Vector.<F_absGrid>();
         _loc4_ = 1;
         while(_loc4_ <= 6)
         {
            m_vecRewards.push(new F_absGrid(_loc4_,m_mainView["fla_mcGrid" + _loc4_] as MovieClip));
            _loc1_ = ArenaController.instance.getRewardXMLStrByKillNum(m_rewardKillNum[_loc4_ - 1],"ChampionReward");
            _loc2_ = _loc1_.split(/,/);
            _loc3_ = int(_loc2_[0]);
            _loc6_ = ArenaController.instance.getRewardInfoXMLStr(_loc3_,"RewardList");
            _loc7_ = _loc6_.split(/,/);
            _loc5_ = GameData.g_propList.getProp(int(_loc7_[0]));
            if(_loc5_)
            {
               _loc5_.curHeapNum = int(_loc7_[1]);
               m_vecRewards[_loc4_ - 1].addOrUpdateIcon(_loc5_);
            }
            _loc4_++;
         }
         m_mcProgress = m_mainView["fla_mcKillProgress"];
         m_mcProgress.gotoAndStop(1);
         m_vecKillNum = new Vector.<MovieClip>();
         _loc4_ = 0;
         while(_loc4_ < 3)
         {
            m_vecKillNum.push(m_mainView["fla_mcKillNum" + _loc4_] as MovieClip);
            _loc4_++;
         }
         setKillNum(0);
         m_pkClock = new PKClock(this.m_mainView["fla_mcClock"] as MovieClip,"fla_arena_number",72);
         m_pkClock.visible = false;
         m_mcLockPK = new PKClock(this.m_mainView["fla_mcClock_pk"] as MovieClip,"fla_arena_number_pk",72);
         m_mcLockPK.visible = false;
         m_txtOpenDate = new F_label(this.m_mainView["fla_txtOpenDate"]);
         m_txtOpenDate.text = "";
         m_txtOpenTime = new F_label(this.m_mainView["fla_txtOpenTime"]);
         m_txtOpenTime.text = "21:00~22:00";
         m_btnApply = new F_button(this.m_mainView["fla_btnApply"]);
         m_btnApply.addEventListener("click",onApply);
         this.m_textMode = new F_label(m_mainView["fla_textMode"] as TextField);
         this.m_textMode.text = m_roomName;
         this.m_txtArenaName = new F_label(m_mainView["fla_textRoomArenaName"] as TextField);
         this.m_txtArenaName.text = "";
         this.m_txtPassName = new F_label(m_mainView["fla_textPassName"] as TextField);
         this.m_txtPassName.text = "";
         if(m_iTime > 0)
         {
            countDownArena(m_iTime,m_iType);
         }
      }
      
      override protected function addAllEventListener() : void
      {
      }
      
      override protected function removeAllEventListener() : void
      {
      }
      
      override protected function resetData() : void
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         var _loc1_:String = null;
         m_index = AreaVoteControll.instance.m_currentOpen;
         if(m_audiencePanel != null)
         {
            m_audiencePanel.update();
            _loc3_ = 0;
            while(_loc3_ < this.m_playerNum)
            {
               if(_loc3_ < this.m_playerArr.length)
               {
                  (this.m_playerArr[_loc3_] as ArenaPlayerItem).refresh();
               }
               _loc3_++;
            }
            if(GameData.me.siteType == 1)
            {
               m_btnApply.visible = true;
            }
            else
            {
               m_btnApply.visible = false;
            }
            setKillNum(ArenaController.instance.winNum);
            m_xml = AreaVoteControll.instance.getArenaDateBySoulNation(m_index);
            _loc2_ = m_xml["ArenaName"];
            this.m_txtArenaName.text = _loc2_;
            this.m_txtPassName.text = RoomControl.getInstance().stateData.roomData.name;
            if(m_index != -1)
            {
               switch(m_index - 1)
               {
                  case 0:
                     _loc1_ = "日";
                     break;
                  case 1:
                     _loc1_ = "五";
                     break;
                  case 2:
                     _loc1_ = "三";
                     break;
                  case 3:
                     _loc1_ = "一";
               }
            }
            m_txtOpenDate.htmlText = "擂台开放时间:每周" + _loc1_;
         }
      }
      
      private function setKillNum(param1:int) : void
      {
         var _loc3_:int = 0;
         if(param1 >= 999)
         {
            param1 = 999;
         }
         _loc3_ = 0;
         while(_loc3_ < 3)
         {
            m_vecKillNum[_loc3_].gotoAndStop(int(param1 / Math.pow(10,_loc3_)) % 10 + 1);
            _loc3_++;
         }
         var _loc2_:int = 100 * param1 / 15;
         _loc2_ = int(_loc2_ >= 100 ? 100 : _loc2_);
         m_mcProgress.gotoAndStop(_loc2_);
      }
      
      override protected function resetState() : void
      {
         trace("玩家已经真正进入房间");
         if(this.isMatching)
         {
            m_pkClock.visible = true;
            m_mcLockPK.visible = true;
         }
         else
         {
            stopAllClock();
         }
      }
      
      public function countDownArena(param1:int = 30, param2:int = 0) : void
      {
         m_iTime = 0;
         m_iType = param2;
         stopAllClock();
         if(m_pkClock && m_iType > 0)
         {
            if(m_iType == 1)
            {
               this.m_pkClock.startCountDown(param1);
               m_pkClock.addEventListener("CHANGE_TIME",onClockChangeTime);
               m_pkClock.visible = true;
            }
            else
            {
               m_mcLockPK.startCountDown(param1);
               m_mcLockPK.addEventListener("CHANGE_TIME",onClockChangeTime);
               m_mcLockPK.visible = true;
            }
         }
         else
         {
            m_iTime = param1;
         }
      }
      
      private function onApply(param1:MouseEvent) : void
      {
         if(ArenaController.instance.isPK == RoomControl.getInstance().stateData.roomData.serialNumber)
         {
            return;
         }
         ArenaPKSend.requestArenaPK();
         ArenaController.instance.onSetArenaData(ArenaController.instance.lastFightTime,RoomControl.getInstance().stateData.roomData.serialNumber,ArenaController.instance.winNum);
      }
      
      override public function show() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         super.show();
         ArenaPKSend.requestArenaPKData();
         ArenaPKSend.requestKillNum();
         if(m_textMode)
         {
            _loc1_ = RoomControl.getInstance().stateData.roomType;
            _loc2_ = _loc1_ - 19;
            this.m_textMode.text = m_roomNameArr[_loc2_];
         }
      }
      
      override public function addChatMsgToPlayer(param1:int, param2:DataChatMsg) : void
      {
         var _loc3_:ArenaPlayerItem = null;
         for each(_loc3_ in this.m_playerArr)
         {
            _loc3_.addPlayerChat(param1,param2);
         }
      }
      
      override public function hide() : void
      {
         super.hide();
         if(m_pkClock)
         {
            m_pkClock.visible = false;
            m_pkClock.stopCountDown();
            m_pkClock.removeEventListener("CHANGE_TIME",onClockChangeTime);
            m_mcLockPK.visible = false;
            m_mcLockPK.stopCountDown();
            m_mcLockPK.removeEventListener("CHANGE_TIME",onClockChangeTime);
         }
      }
      
      override protected function onClockChangeTime(param1:ParameterEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         if(_loc2_ <= 0)
         {
            stopAllClock();
         }
      }
      
      private function stopAllClock() : void
      {
         if(m_pkClock)
         {
            m_pkClock.visible = false;
            m_pkClock.stopCountDown();
            m_pkClock.removeEventListener("CHANGE_TIME",onClockChangeTime);
            m_mcLockPK.visible = false;
            m_mcLockPK.stopCountDown();
            m_mcLockPK.removeEventListener("CHANGE_TIME",onClockChangeTime);
         }
      }
   }
}

