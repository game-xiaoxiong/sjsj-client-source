package newFunc.teamHall
{
   import cfg.Global;
   import control.escapemonster.EscapeMonsterController;
   import control.room.RoomControl;
   import data.Adventure.AdventureData;
   import data.Adventure.AdventureModel;
   import data.GameData;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.prompt.PromptControl;
   import uiComponent.text.F_label;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   
   public class TeamHallMyTeamPanel
   {
      
      private static var MATCH_TIME:int = 30000;
      
      private var m_mainView:MovieClip;
      
      private var m_mcTeamInfo:MovieClip;
      
      private var m_mcNoTeam:MovieClip;
      
      private var m_txtPassName:F_label;
      
      private var m_txtPassTime:F_label;
      
      private var m_btnSelect:SimpleButton;
      
      private var m_btnExit:SimpleButton;
      
      private var m_btnStart:SimpleButton;
      
      private var m_btnCancel:SimpleButton;
      
      private var m_btnReady:SimpleButton;
      
      private var m_mcBuy:TeamHallQuickBuy;
      
      private var m_txtLeaderName:F_label;
      
      private var m_mcLeader:MovieClip;
      
      private var m_btnCancelMatch:SimpleButton;
      
      private var m_btnMatch:SimpleButton;
      
      private var m_txtCountDown:F_label;
      
      private var m_memberItemList:Array = [];
      
      private var m_inRoom:Boolean;
      
      private var m_frameTime:int;
      
      private var m_tips:F_itemTip;
      
      public function TeamHallMyTeamPanel(param1:MovieClip)
      {
         super();
         m_mainView = param1;
         abs_initChildrenName();
      }
      
      private function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         m_mcTeamInfo = m_mainView["fla_mcTeamInfo"];
         m_mcNoTeam = m_mainView["fla_mcNoTeam"];
         m_mcBuy = new TeamHallQuickBuy(m_mcTeamInfo["fla_mcBuy"]);
         m_mcLeader = m_mcTeamInfo["fla_mcLeader"];
         m_txtCountDown = new F_label(m_mcTeamInfo["fla_txtCountDown"]);
         m_txtCountDown.text = "";
         m_txtPassName = new F_label(m_mainView["fla_txtPassName"]);
         m_txtLeaderName = new F_label(m_mcLeader["fla_txtLeaderName"]);
         m_mcLeader.visible = false;
         m_txtPassTime = new F_label(m_mcTeamInfo["fla_txtTime"]);
         m_txtPassTime.text = "";
         this.m_txtPassTime.textField.mouseEnabled = true;
         this.m_tips = new F_itemTip(this.m_txtPassTime.textField);
         this.m_tips.tipWidth = 240;
         this.m_tips.tipContent = TeamHallControl.ASSIST_FIGHT_DESC;
         m_btnSelect = m_mainView["fla_btnSelectPass"] as SimpleButton;
         m_btnStart = m_mcTeamInfo["fla_btnStart"] as SimpleButton;
         m_btnExit = m_mcTeamInfo["fla_btnExit"] as SimpleButton;
         m_btnCancel = m_mcTeamInfo["fla_btnCancel"] as SimpleButton;
         m_btnReady = m_mcTeamInfo["fla_btnReady"] as SimpleButton;
         m_btnMatch = m_mcTeamInfo["fla_btnMatch"] as SimpleButton;
         m_btnCancelMatch = m_mcTeamInfo["fla_btnCancelMatch"] as SimpleButton;
         m_btnSelect.addEventListener("click",onSelectClick);
         m_btnStart.addEventListener("click",onStartClick);
         m_btnExit.addEventListener("click",onExitClick);
         m_btnCancel.addEventListener("click",onCancelClick);
         m_btnReady.addEventListener("click",onReadyClick);
         m_btnCancelMatch.addEventListener("click",onCancelMatchClick);
         m_btnMatch.addEventListener("click",onMatchClick);
         _loc1_ = 1;
         while(_loc1_ < 4)
         {
            this.m_memberItemList.push(new RoomMemberItem(m_mcTeamInfo["fla_mcMemberItem" + _loc1_],_loc1_,1));
            _loc1_++;
         }
         Global.g_LocalEvents.addEventListener("UPDATE_ASSIST_FIGHT_CHANGE",onAssistFightChange);
      }
      
      private function onAssistFightChange(param1:LocalEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:AdventureData = AdventureModel.getInstance().getDataById(TeamHallControl.getInstance().selectedPassId);
         if(!_loc3_)
         {
            _loc3_ = TeamHallControl.hunterPassList[TeamHallControl.getInstance().selectedPassId];
         }
         else
         {
            _loc2_ = int(AdventureModel.getInstance().getLimitCount(_loc3_.id));
            if(_loc2_ > 0)
            {
               this.m_txtPassTime.text = RoomControl.getInstance().getAdventureTimesDes(_loc3_.id);
            }
         }
      }
      
      private function onLeaderUpdate(param1:LocalEvent) : void
      {
         this.m_txtLeaderName.text = RoomControl.getInstance().stateData.roomData.name;
      }
      
      private function onCancelMatchClick(param1:MouseEvent) : void
      {
         if(m_inRoom)
         {
            if(!RoomControl.getInstance().stateData.isRoomOwner)
            {
               PromptControl.getInstance().autoDestroyText("队长才能取消匹配");
               return;
            }
            TeamHallSend.requestStartMatch(0);
         }
      }
      
      private function onMatchClick(param1:MouseEvent) : void
      {
         if(m_inRoom)
         {
            if(!RoomControl.getInstance().stateData.isRoomOwner)
            {
               PromptControl.getInstance().autoDestroyText("队长才能开启匹配");
               return;
            }
            TeamHallSend.requestStartMatch(1);
            this.m_frameTime = 0;
         }
      }
      
      private function onSelectClick(param1:MouseEvent) : void
      {
         if(m_inRoom)
         {
            if(TeamHallControl.getInstance().isMatch == 1)
            {
               PromptControl.getInstance().autoDestroyText("匹配状态中不能更换副本");
               return;
            }
            if(!RoomControl.getInstance().stateData.isRoomOwner)
            {
               PromptControl.getInstance().autoDestroyText("队长才能更换副本");
               return;
            }
         }
         TeamHallControl.getInstance().openSelectPass(2);
      }
      
      private function onStartClick(param1:MouseEvent) : void
      {
         var _type:int;
         var _data:AdventureData;
         var evt:MouseEvent = param1;
         var _callBack:* = function():void
         {
            RoomControl.getInstance().requestEnterPass(RoomControl.getInstance().stateData.roomData.type);
         };
         if(TeamHallControl.getInstance().isMatch == 1)
         {
            PromptControl.getInstance().autoDestroyText("当前处于匹配状态中");
            return;
         }
         if(!RoomControl.getInstance().stateData.isAllReady)
         {
            PromptControl.getInstance().autoDestroyText("还有队员处于未准备状态");
            return;
         }
         _type = RoomControl.getInstance().stateData.roomData.type;
         _data = AdventureModel.getInstance().getDataById(_type);
         if(_type >= 800005 && _type <= 800007)
         {
            if(_data == null)
            {
               RoomControl.getInstance().requestEnterPass(_type);
               trace("战魂殿副本:" + _type);
               return;
            }
         }
         if(_data.vit > GameData.me.nowVit)
         {
            PromptControl.getInstance().autoDestroyTextAtMousePosition("活力值不足");
            return;
         }
         if(EscapeMonsterController.isDragonTower(_type))
         {
            if(!RoomControl.canEnterRoom(_type))
            {
               return;
            }
         }
         RoomControl.getInstance().requestEnterPass(RoomControl.getInstance().stateData.roomData.type);
      }
      
      private function onExitClick(param1:MouseEvent) : void
      {
         RoomControl.getInstance().requestLeaveRoom();
      }
      
      private function onCancelClick(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().stateData.state == 1)
         {
            RoomControl.getInstance().requestChangeReadyState(0);
         }
      }
      
      private function onReadyClick(param1:MouseEvent) : void
      {
         if(RoomControl.getInstance().checkCanEnter(RoomControl.getInstance().stateData.roomType))
         {
            if(RoomControl.getInstance().stateData.state == 0)
            {
               if(RoomControl.getInstance().stateData.state == 0)
               {
                  RoomControl.getInstance().requestChangeReadyState(1);
               }
            }
         }
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc2_:AdventureData = null;
         var _loc1_:int = 0;
         m_inRoom = RoomControl.getInstance().isInRoom;
         this.m_btnExit.visible = m_inRoom;
         this.m_mcNoTeam.visible = !m_inRoom;
         this.m_mcTeamInfo.visible = m_inRoom;
         this.m_mcLeader.visible = m_inRoom;
         this.m_btnCancelMatch.visible = false;
         this.m_btnMatch.visible = false;
         this.m_txtPassTime.text = "";
         this.m_tips.tipContent = "";
         if(m_inRoom)
         {
            _loc3_ = 0;
            while(_loc3_ < 3)
            {
               (this.m_memberItemList[_loc3_] as RoomMemberItem).refresh();
               _loc3_++;
            }
            this.resetState();
            _loc2_ = AdventureModel.getInstance().getDataById(TeamHallControl.getInstance().selectedPassId);
            if(!_loc2_)
            {
               _loc2_ = TeamHallControl.hunterPassList[TeamHallControl.getInstance().selectedPassId];
            }
            else
            {
               _loc1_ = int(AdventureModel.getInstance().getLimitCount(_loc2_.id));
               if(_loc1_ > 0)
               {
                  this.m_txtPassTime.text = RoomControl.getInstance().getAdventureTimesDes(_loc2_.id);
               }
            }
            if(_loc2_)
            {
               this.m_txtPassName.text = _loc2_.title;
               if(RoomControl.checkCanAssistFight(_loc2_.id))
               {
                  this.m_tips.tipContent = TeamHallControl.ASSIST_FIGHT_DESC;
               }
            }
            if(RoomControl.getInstance().stateData.isRoomOwner)
            {
               this.m_btnCancelMatch.visible = TeamHallControl.getInstance().isMatch == 1;
               this.m_btnMatch.visible = TeamHallControl.getInstance().isMatch == 0;
            }
            onLeaderUpdate(null);
         }
         else
         {
            this.m_txtPassName.text = "";
            TeamHallControl.getInstance().isMatch = 0;
            TeamHallControl.getInstance().selectedPassId = 0;
         }
         if(TeamHallControl.getInstance().isMatch == 0)
         {
            this.m_txtCountDown.text = "";
            this.m_frameTime = 0;
         }
         else
         {
            refreshCountDown();
         }
      }
      
      public function refreshCountDown(param1:int = 0) : void
      {
         m_frameTime += param1;
         var _loc2_:int = (MATCH_TIME - m_frameTime) / 1000 + 1;
         if(_loc2_ > MATCH_TIME)
         {
            _loc2_ = MATCH_TIME;
         }
         this.m_txtCountDown.text = _loc2_.toString();
         if(m_frameTime >= MATCH_TIME)
         {
            TeamHallSend.requestStartMatch(0);
            m_frameTime = 0;
         }
      }
      
      private function get state() : int
      {
         return RoomControl.getInstance().stateData.state;
      }
      
      private function get isMatching() : Boolean
      {
         return RoomControl.getInstance().stateData.isStartMatch;
      }
      
      private function resetState() : void
      {
         m_btnCancel.visible = false;
         m_btnStart.visible = false;
         m_btnReady.visible = false;
         if(!this.isMatching)
         {
            switch(this.state)
            {
               case 0:
                  m_btnReady.visible = true;
                  break;
               case 1:
                  m_btnCancel.visible = true;
                  break;
               case 2:
                  m_btnStart.visible = true;
            }
         }
         else if(this.isMatching)
         {
            switch(this.state)
            {
               case 0:
               case 1:
                  break;
               case 2:
                  m_btnCanelMatch.visible = true;
            }
         }
         if(this.m_btnStart.visible)
         {
            if(!RoomControl.getInstance().stateData.isAllReady)
            {
               this.m_btnStart.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               this.m_btnStart.filters = null;
            }
         }
      }
      
      public function set visible(param1:Boolean) : void
      {
         this.m_mainView.visible = param1;
      }
   }
}

